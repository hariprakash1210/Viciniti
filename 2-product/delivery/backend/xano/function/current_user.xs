function "current_user" {
  description = "Resolve the authenticated user from $auth.id (FB-010: never trust token extras) and assert the account is active."
  input {
  }
  stack {
    precondition ($auth.id != null) {
      error_type = "accessdenied"
      error = "Authentication required"
    }
    db.get "user" {
      field_name = "id"
      field_value = $auth.id
    } as $u
    precondition ($u != null) {
      error_type = "accessdenied"
      error = "Account not found"
    }
    precondition ($u.status == "active") {
      error_type = "accessdenied"
      error = "Account is not active"
    }
  }
  response = $u
  guid = "YgmEd6_lYLovYo_7h0ch9vRf6xw"
}
