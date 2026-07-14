query "listing_get" verb=GET {
  api_group = "market"
  auth = "user"
  description = "Single listing with seller, geography/scope visibility enforced (sellers always see their own)."
  input {
    int listing_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "listing" {
      field_name = "id"
      field_value = $input.listing_id
    } as $lst
    precondition ($lst != null && $lst.status != "deleted" && $lst.status != "removed") {
      error_type = "notfound"
      error = "Listing not found"
    }
    conditional {
      if ($lst.seller_id != $u.id) {
        function.run "visible_locality_ids" {
          input = { user_id: $u.id }
        } as $vis
        var $allowed { value = false }
        conditional {
          if ($lst.locality_id == $vis.home_id) {
            var.update $allowed { value = true }
          }
          elseif ((($vis.adjacent_ids|some:$$ == $lst.locality_id) == true) && ($lst.scope == "nearby" || $lst.scope == "city")) {
            var.update $allowed { value = true }
          }
          elseif ((($vis.city_ids|some:$$ == $lst.locality_id) == true) && $lst.scope == "city") {
            var.update $allowed { value = true }
          }
        }
        precondition ($allowed == true) {
          error_type = "accessdenied"
          error = "This listing is outside your area"
        }
      }
    }
    db.get "user" {
      field_name = "id"
      field_value = $lst.seller_id
    } as $seller
    var $resp {
      value = {
        listing: $lst,
        seller: { id: $seller.id, name: $seller.name, avatar: $seller.avatar }
      }
    }
  }
  response = $resp
  guid = "-Ng0Rsaw0iaRDkbhFss6INzrER0"
}
