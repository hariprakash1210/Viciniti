query "listing_delete" verb=POST {
  api_group = "market"
  auth = "user"
  description = "Soft-delete a listing (seller) or remove it (locality moderator, audited)."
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
    precondition ($lst != null && $lst.status != "deleted") {
      error_type = "notfound"
      error = "Listing not found"
    }
    var $new_status { value = "deleted" }
    var $is_seller { value = ($lst.seller_id == $u.id) }
    conditional {
      if ($is_seller == false) {
        function.run "require_moderator" {
          input = { user_id: $u.id }
        } as $mod
        precondition ($mod.locality_id == $lst.locality_id) {
          error_type = "accessdenied"
          error = "You can only moderate your own locality"
        }
        var.update $new_status { value = "removed" }
        db.add "moderation_action" {
          data = {
            actor_id: $u.id,
            target_kind: "listing",
            target_id: $lst.id,
            action: "remove",
            reason: "moderator delete",
            report_id: 0
          }
        } as $ma
      }
    }
    db.edit "listing" {
      field_name = "id"
      field_value = $lst.id
      data = { status: $new_status }
    }
    var $resp { value = { status: $new_status } }
  }
  response = $resp
  guid = "XLzjpzV79vIKWfpaibaR2b6wZ30"
}
