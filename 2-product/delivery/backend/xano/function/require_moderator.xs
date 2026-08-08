function "require_moderator" {
  description = "Assert the user is a locality moderator/admin or a platform admin. Returns the membership."
  input {
    int user_id
  }
  stack {
    function.run "require_membership" {
      input = { user_id: $input.user_id }
    } as $m
    db.get "user" {
      field_name = "id"
      field_value = $input.user_id
    } as $u
    var $allowed { value = false }
    conditional {
      if ($m.role == "moderator" || $m.role == "admin") {
        var.update $allowed { value = true }
      }
    }
    conditional {
      if ($u.is_platform_admin == true) {
        var.update $allowed { value = true }
      }
    }
    precondition ($allowed == true) {
      error_type = "accessdenied"
      error = "Moderator access required"
    }
  }
  response = $m
  guid = "WTCuFvtXsp-GAK8lLtnDLDp38G8"
}
