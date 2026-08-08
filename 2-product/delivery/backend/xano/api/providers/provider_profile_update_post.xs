query "provider_profile_update" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Update own provider profile fields."
  input {
    text display_name? filters=trim
    text bio?
    int years_experience?
    bool phone_public?
    bool whatsapp_available?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_provider" {
      input = { user_id: $u.id }
    } as $p
    var $updates { value = {} }
    conditional {
      if ($input.display_name != null && (($input.display_name|strlen) >= 3)) {
        var.update $updates { value = $updates|set:"display_name":$input.display_name }
      }
    }
    conditional {
      if ($input.bio != null) {
        var.update $updates { value = $updates|set:"bio":$input.bio }
      }
    }
    conditional {
      if ($input.years_experience != null && $input.years_experience >= 0) {
        var.update $updates { value = $updates|set:"years_experience":$input.years_experience }
      }
    }
    conditional {
      if ($input.phone_public != null) {
        var.update $updates { value = $updates|set:"phone_public":$input.phone_public }
      }
    }
    conditional {
      if ($input.whatsapp_available != null) {
        var.update $updates { value = $updates|set:"whatsapp_available":$input.whatsapp_available }
      }
    }
    db.patch "provider_profile" {
      field_name = "id"
      field_value = $p.id
      data = $updates
    } as $updated
    var $resp { value = $updated }
  }
  response = $resp
  guid = "gQSd5ot1VkNb6AHy3paXUaXjELI"
}
