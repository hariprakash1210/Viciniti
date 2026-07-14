function "require_platform_admin" {
  description = "Assert the user is a platform admin. Returns the user."
  input {
    int user_id
  }
  stack {
    db.get "user" {
      field_name = "id"
      field_value = $input.user_id
    } as $u
    precondition ($u != null && $u.is_platform_admin == true) {
      error_type = "accessdenied"
      error = "Platform admin access required"
    }
  }
  response = $u
  guid = "9rBbC3KEEYrZSogPUYgbHi4ek3I"
}
