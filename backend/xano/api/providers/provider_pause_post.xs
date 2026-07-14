query "provider_pause" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Pause/unpause own provider profile (paused providers drop out of the directory)."
  input {
    bool paused
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_provider" {
      input = { user_id: $u.id }
    } as $p
    var $new_status { value = "active" }
    conditional {
      if ($input.paused == true) {
        var.update $new_status { value = "paused" }
      }
    }
    db.edit "provider_profile" {
      field_name = "id"
      field_value = $p.id
      data = { status: $new_status }
    } as $updated
    var $resp { value = { status: $new_status } }
  }
  response = $resp
  guid = "KffkGUILN85jyb_kyqZiIAkzP0E"
}
