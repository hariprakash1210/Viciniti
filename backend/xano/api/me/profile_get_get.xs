query "profile_get" verb=GET {
  api_group = "me"
  auth = "user"
  description = "Current user bundle: profile, home membership + locality, provider flag, unread notification count."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "membership" {
      field_name = "user_id"
      field_value = $u.id
    } as $m
    var $locality { value = null }
    conditional {
      if ($m != null) {
        db.get "locality" {
          field_name = "id"
          field_value = $m.locality_id
        } as $loc
        var.update $locality { value = $loc }
      }
    }
    db.get "provider_profile" {
      field_name = "user_id"
      field_value = $u.id
    } as $prov
    db.query "notification" {
      where = $db.notification.user_id == $u.id && $db.notification.read_at == 0
      return = { type: "count" }
    } as $unread
    var $resp {
      value = {
        user: {
          id: $u.id,
          name: $u.name,
          phone: $u.phone,
          email: $u.email,
          avatar: $u.avatar,
          language: $u.language,
          is_platform_admin: $u.is_platform_admin
        },
        membership: $m,
        locality: $locality,
        provider: $prov,
        unread_notifications: $unread
      }
    }
  }
  response = $resp
  guid = "Qla4cLVEvlD-7NwMhgMhpia1tu4"
}
