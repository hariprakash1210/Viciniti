function "require_provider" {
  description = "Return the user's active provider profile or fail with 403."
  input {
    int user_id
  }
  stack {
    db.get "provider_profile" {
      field_name = "user_id"
      field_value = $input.user_id
    } as $p
    precondition ($p != null) {
      error_type = "accessdenied"
      error = "No provider profile. Apply first."
    }
    precondition ($p.status != "suspended") {
      error_type = "accessdenied"
      error = "Provider profile is suspended"
    }
  }
  response = $p
  guid = "Glz5VlRV68fLj8Fuknm8oMiHVk0"
}
