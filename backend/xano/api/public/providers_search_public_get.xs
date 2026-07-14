query "providers_search_public" verb=GET {
  api_group = "public"
  description = "Limited public provider search: VERIFIED + active providers serving a locality, minimal fields only (name, rating, counts). Full directory requires membership (vcnt_providers)."
  input {
    int locality_id
    int category_id?=0
  }
  stack {
    db.query "provider_area" {
      where = $db.provider_area.locality_id == $input.locality_id
      return = { type: "list" }
    } as $areas
    var $items { value = [] }
    foreach ($areas) {
      each as $area {
        db.get "provider_profile" {
          field_name = "id"
          field_value = $area.provider_id
        } as $p
        conditional {
          if ($p != null && $p.verification_status == "verified" && $p.status == "active") {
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
                var.update $items {
                  value = $items|push:{
                    id: $p.id,
                    display_name: $p.display_name,
                    avg_rating: $p.avg_rating,
                    review_count: $p.review_count,
                    verified: true
                  }
                }
              }
            }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($items|count) } }
  }
  response = $resp
  guid = "-mJoTwacmaV8CQ7ntA5xmGx49u4"
}
