query "provider_areas_set" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Replace the provider's service areas (1-10 localities — the owner's multi-area geography model). Providers serve areas beyond where they live."
  input {
    int[] locality_ids
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_provider" {
      input = { user_id: $u.id }
    } as $p
    precondition ((($input.locality_ids|count) >= 1) && (($input.locality_ids|count) <= 10)) {
      error_type = "inputerror"
      error = "Pick 1 to 10 service localities"
    }
    var $unique_ids { value = ($input.locality_ids|unique) }
    foreach ($unique_ids) {
      each as $loc_id {
        db.get "locality" {
          field_name = "id"
          field_value = $loc_id
        } as $loc
        precondition (`$loc != null`) {
          error_type = "inputerror"
          error = "Unknown locality"
        }
      }
    }
    db.query "provider_area" {
      where = $db.provider_area.provider_id == $p.id
      return = { type: "list" }
    } as $existing
    foreach ($existing) {
      each as $row {
        conditional {
          if (`($unique_ids|some:$$ == $row.locality_id) == false`) {
            db.del "provider_area" {
              field_name = "id"
              field_value = $row.id
            }
          }
        }
      }
    }
    var $existing_ids { value = ($existing|map:$$.locality_id) }
    foreach ($unique_ids) {
      each as $loc_id {
        conditional {
          if (`($existing_ids|some:$$ == $loc_id) == false`) {
            db.add "provider_area" {
              data = { provider_id: $p.id, locality_id: $loc_id }
            } as $added
          }
        }
      }
    }
    var $resp { value = { locality_ids: $unique_ids } }
  }
  response = $resp
  guid = "cJP0nmrV4HCRyKZ8JuDKCfj4p8s"
}
