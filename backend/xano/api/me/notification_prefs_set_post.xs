query "notification_prefs_set" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Set the delivery mode for one notification category (immediate/daily/weekly/off)."
  input {
    text category
    text mode
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    var $valid_modes { value = ["immediate", "daily", "weekly", "off"] }
    precondition (($valid_modes|some:$$ == $input.mode) == true) {
      error_type = "inputerror"
      error = "Invalid mode"
    }
    db.query "notification_pref" {
      where = $db.notification_pref.user_id == $u.id && $db.notification_pref.category == $input.category
      return = { type: "single" }
    } as $existing
    var $row { value = null }
    conditional {
      if ($existing == null) {
        db.add "notification_pref" {
          data = { user_id: $u.id, category: $input.category, mode: $input.mode }
        } as $created
        var.update $row { value = $created }
      }
      else {
        db.edit "notification_pref" {
          field_name = "id"
          field_value = $existing.id
          data = { mode: $input.mode }
        } as $updated
        var.update $row { value = $updated }
      }
    }
    var $resp { value = $row }
  }
  response = $resp
  guid = "nJ6Y8V7fccmHOdO9Fl3kESlXuIc"
}
