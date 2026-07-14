query "profile_update" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Update own profile fields (DPDP correction right). Avatar upload via file input to public native storage (ASM-030)."
  input {
    text name? filters=trim
    text email? filters=trim|lower
    text language?
    file avatar_file?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    var $updates { value = {} }
    conditional {
      if ($input.name != null && (($input.name|strlen) >= 2)) {
        var.update $updates { value = $updates|set:"name":$input.name }
      }
    }
    conditional {
      if ($input.email != null) {
        var.update $updates { value = $updates|set:"email":$input.email }
      }
    }
    conditional {
      if ($input.language != null) {
        var.update $updates { value = $updates|set:"language":$input.language }
      }
    }
    conditional {
      if ($input.avatar_file != null) {
        storage.create_image {
          value = $input.avatar_file
          access = "public"
          filename = $input.avatar_file.name
        } as $img
        var.update $updates { value = $updates|set:"avatar":$img }
      }
    }
    db.patch "user" {
      field_name = "id"
      field_value = $u.id
      data = $updates
    } as $updated
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "profile_update", entity: "user", entity_id: $u.id, meta: null }
    } as $audit_id
    var $resp {
      value = {
        id: $updated.id,
        name: $updated.name,
        email: $updated.email,
        language: $updated.language,
        avatar: $updated.avatar
      }
    }
  }
  response = $resp
  guid = "Y_S1OKMYN7NTjWZ_wpXHYScpfOk"
}
