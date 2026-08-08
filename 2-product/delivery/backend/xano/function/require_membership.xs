function "require_membership" {
  description = "Return the user's active home-locality membership or fail with 403."
  input {
    int user_id
  }
  stack {
    db.get "membership" {
      field_name = "user_id"
      field_value = $input.user_id
    } as $m
    precondition ($m != null) {
      error_type = "accessdenied"
      error = "Join a locality first"
    }
    precondition ($m.status == "active") {
      error_type = "accessdenied"
      error = "Membership is not active"
    }
  }
  response = $m
  guid = "7SvqxVufVY_nsbVL2QbO7n7sHSI"
}
