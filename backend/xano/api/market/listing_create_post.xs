query "listing_create" verb=POST {
  api_group = "market"
  auth = "user"
  description = "Create a classifieds listing (member+, community_content consent). Auto-expires after config listing_ttl_days (default 45)."
  input {
    text title filters=trim
    text description
    text category
    decimal price?=0
    text price_kind?="fixed"
    text scope?="nearby"
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    function.run "consent_check" {
      input = { user_id: $u.id, purpose: "community_content" }
    } as $consent
    function.run "rate_check" {
      input = { key: ("lst:" ~ ($u.id|to_text)), limit: 10, window_secs: 86400 }
    } as $rc
    precondition (($input.title|strlen) >= 3) {
      error_type = "inputerror"
      error = "Title is too short"
    }
    var $valid_categories { value = ["furniture", "electronics", "appliances", "vehicles", "books", "kids", "clothing", "home_garden", "sports", "free", "other"] }
    precondition (($valid_categories|some:$$ == $input.category) == true) {
      error_type = "inputerror"
      error = "Invalid category"
    }
    var $valid_kinds { value = ["fixed", "negotiable", "free"] }
    precondition (($valid_kinds|some:$$ == $input.price_kind) == true) {
      error_type = "inputerror"
      error = "Invalid price_kind"
    }
    var $valid_scopes { value = ["locality", "nearby", "city"] }
    precondition (($valid_scopes|some:$$ == $input.scope) == true) {
      error_type = "inputerror"
      error = "Invalid scope"
    }
    var $price { value = $input.price }
    conditional {
      if ($input.price_kind == "free") {
        var.update $price { value = 0 }
      }
    }
    precondition ($price >= 0) {
      error_type = "inputerror"
      error = "Price cannot be negative"
    }
    function.run "config_get" {
      input = { key: "listing_ttl_days", fallback: 45 }
    } as $ttl_days
    var $ttl_secs { value = $ttl_days * 86400 }
    db.add "listing" {
      data = {
        seller_id: $u.id,
        locality_id: $m.locality_id,
        title: $input.title,
        description: $input.description,
        category: $input.category,
        price: $price,
        price_kind: $input.price_kind,
        scope: $input.scope,
        status: "active",
        expires_at: (now|add_secs_to_timestamp:$ttl_secs),
        sold_at: 0
      }
    } as $listing
    var $resp { value = $listing }
  }
  response = $resp
  guid = "9cCgRBeHDF5Sg7Ynku7MNroc1Kw"
}
