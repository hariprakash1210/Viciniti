query "provider_categories_set" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Replace the provider's service categories (1-5, from the seeded set). Loop add/delete per FB-020i."
  input {
    int[] category_ids
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_provider" {
      input = { user_id: $u.id }
    } as $p
    precondition ((($input.category_ids|count) >= 1) && (($input.category_ids|count) <= 5)) {
      error_type = "inputerror"
      error = "Pick 1 to 5 categories"
    }
    var $unique_ids { value = ($input.category_ids|unique) }
    foreach ($unique_ids) {
      each as $cat_id {
        db.get "provider_category" {
          field_name = "id"
          field_value = $cat_id
        } as $cat
        precondition (`$cat != null && $cat.status == "active"`) {
          error_type = "inputerror"
          error = "Unknown category"
        }
      }
    }
    db.query "provider_category_map" {
      where = $db.provider_category_map.provider_id == $p.id
      return = { type: "list" }
    } as $existing
    foreach ($existing) {
      each as $row {
        conditional {
          if (`($unique_ids|some:$$ == $row.category_id) == false`) {
            db.del "provider_category_map" {
              field_name = "id"
              field_value = $row.id
            }
          }
        }
      }
    }
    var $existing_ids { value = ($existing|map:$$.category_id) }
    foreach ($unique_ids) {
      each as $cat_id {
        conditional {
          if (`($existing_ids|some:$$ == $cat_id) == false`) {
            db.add "provider_category_map" {
              data = { provider_id: $p.id, category_id: $cat_id }
            } as $added
          }
        }
      }
    }
    var $resp { value = { category_ids: $unique_ids } }
  }
  response = $resp
  guid = "7694-uhjapxWIFWpIXe3jNr9WRg"
}
