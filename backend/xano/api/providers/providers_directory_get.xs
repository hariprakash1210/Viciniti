query "providers_directory" verb=GET {
  api_group = "providers"
  auth = "user"
  description = "Member directory of providers serving a locality (default: caller's home), optional category filter. Verified providers rank first, then by rating. Contact details are never exposed here — enquiries and messaging carry the connection."
  input {
    int locality_id?=0
    int category_id?=0
    int offset?=0
    int limit?=20
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    var $target { value = $input.locality_id }
    conditional {
      if ($target == 0) {
        var.update $target { value = $m.locality_id }
      }
    }
    db.query "provider_area" {
      where = $db.provider_area.locality_id == $target
      return = { type: "list" }
    } as $areas
    var $entries { value = [] }
    foreach ($areas) {
      each as $area {
        db.get "provider_profile" {
          field_name = "id"
          field_value = $area.provider_id
        } as $p
        conditional {
          if (`$p != null && $p.status == "active"`) {
            var $cat_ok { value = true }
            conditional {
              if ($input.category_id > 0) {
                db.query "provider_category_map" {
                  where = $db.provider_category_map.provider_id == $p.id && $db.provider_category_map.category_id == $input.category_id
                  return = { type: "exists" }
                } as $has_cat
                var.update $cat_ok { value = $has_cat }
              }
            }
            conditional {
              if (`$cat_ok == true`) {
                db.query "provider_category_map" {
                  where = $db.provider_category_map.provider_id == $p.id
                  return = { type: "list" }
                } as $cat_maps
                var $verified_rank { value = 0 }
                conditional {
                  if (`$p.verification_status == "verified"`) {
                    var.update $verified_rank { value = 1 }
                  }
                }
                var.update $entries {
                  value = $entries|push:{
                    id: $p.id,
                    display_name: $p.display_name,
                    bio: $p.bio,
                    years_experience: $p.years_experience,
                    verification_status: $p.verification_status,
                    whatsapp_available: $p.whatsapp_available,
                    avg_rating: $p.avg_rating,
                    review_count: $p.review_count,
                    category_ids: ($cat_maps|map:$$.category_id),
                    verified_rank: $verified_rank
                  }
                }
              }
            }
          }
        }
      }
    }
    var $by_rating { value = ($entries|sort:"avg_rating":"decimal":true) }
    var $sorted { value = ($by_rating|sort:"verified_rank":"decimal":true) }
    var $window { value = ($sorted|slice:$input.offset:$input.limit) }
    var $resp { value = { items: $window, total: ($sorted|count), locality_id: $target } }
  }
  response = $resp
  guid = "JiikmnWUE4w_OpQn4qeKCTZHcEg"
}
