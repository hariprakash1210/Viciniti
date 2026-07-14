query "notification_prefs_get" verb=GET {
  api_group = "me"
  auth = "user"
  description = "Per-category notification preferences; categories without a row use the ASM-024 defaults."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "notification_pref" {
      where = $db.notification_pref.user_id == $u.id
      return = { type: "list" }
    } as $rows
    var $resp {
      value = {
        items: $rows,
        defaults: {
          post_activity: "daily",
          reaction: "daily",
          comment_reply: "immediate",
          event: "immediate",
          enquiry: "immediate",
          review: "immediate",
          message: "immediate",
          moderation: "immediate",
          alert: "immediate",
          system: "immediate"
        }
      }
    }
  }
  response = $resp
  guid = "WpAqrNsWPkMqrWQMh8DKewdYB-s"
}
