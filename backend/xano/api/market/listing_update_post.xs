query "listing_update" verb=POST {
  api_group = "market"
  auth = "user"
  description = "Update own listing fields (title/description/price/price_kind/scope) while active or reserved."
  input {
    int listing_id
    text title? filters=trim
    text description?
    decimal price?
    text price_kind?
    text scope?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "listing" {
      field_name = "id"
      field_value = $input.listing_id
    } as $lst
    precondition ($lst != null && $lst.seller_id == $u.id) {
      error_type = "notfound"
      error = "Listing not found"
    }
    precondition ($lst.status == "active" || $lst.status == "reserved") {
      error_type = "inputerror"
      error = "Only active or reserved listings can be edited"
    }
    var $updates { value = {} }
    conditional {
      if ($input.title != null && (($input.title|strlen) >= 3)) {
        var.update $updates { value = $updates|set:"title":$input.title }
      }
    }
    conditional {
      if ($input.description != null) {
        var.update $updates { value = $updates|set:"description":$input.description }
      }
    }
    conditional {
      if ($input.price != null && $input.price >= 0) {
        var.update $updates { value = $updates|set:"price":$input.price }
      }
    }
    conditional {
      if ($input.price_kind != null) {
        var $valid_kinds { value = ["fixed", "negotiable", "free"] }
        precondition (($valid_kinds|some:$$ == $input.price_kind) == true) {
          error_type = "inputerror"
          error = "Invalid price_kind"
        }
        var.update $updates { value = $updates|set:"price_kind":$input.price_kind }
      }
    }
    conditional {
      if ($input.scope != null) {
        var $valid_scopes { value = ["locality", "nearby", "city"] }
        precondition (($valid_scopes|some:$$ == $input.scope) == true) {
          error_type = "inputerror"
          error = "Invalid scope"
        }
        var.update $updates { value = $updates|set:"scope":$input.scope }
      }
    }
    db.patch "listing" {
      field_name = "id"
      field_value = $lst.id
      data = $updates
    } as $updated
    var $resp { value = $updated }
  }
  response = $resp
  guid = "VHy6tNyp_h5TZPUNUlrAs6hxtxE"
}
