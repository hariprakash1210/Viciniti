query "locality_update" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Update locality fields / activate a pilot locality."
  input {
    int locality_id
    text name? filters=trim
    text status?
    text pincode? filters=trim
    int radius_m?
    text description?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.get "locality" {
      field_name = "id"
      field_value = $input.locality_id
    } as $loc
    precondition ($loc != null) {
      error_type = "notfound"
      error = "Locality not found"
    }
    var $updates { value = {} }
    conditional {
      if ($input.name != null) {
        var.update $updates { value = $updates|set:"name":$input.name }
      }
    }
    conditional {
      if ($input.status != null) {
        precondition ($input.status == "pilot" || $input.status == "active") {
          error_type = "inputerror"
          error = "status must be pilot or active"
        }
        var.update $updates { value = $updates|set:"status":$input.status }
      }
    }
    conditional {
      if ($input.pincode != null) {
        var.update $updates { value = $updates|set:"pincode":$input.pincode }
      }
    }
    conditional {
      if ($input.radius_m != null && $input.radius_m > 0) {
        var.update $updates { value = $updates|set:"radius_m":$input.radius_m }
      }
    }
    conditional {
      if ($input.description != null) {
        var.update $updates { value = $updates|set:"description":$input.description }
      }
    }
    db.patch "locality" {
      field_name = "id"
      field_value = $loc.id
      data = $updates
    } as $updated
    var $resp { value = $updated }
  }
  response = $resp
  guid = "F4FISSMoudKZ3nwbdM5oEbszUyo"
}
