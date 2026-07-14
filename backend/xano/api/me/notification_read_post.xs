query "notification_read" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Mark one notification (or all, with notification_id=0) as read. Loop-edit per FB-020i (no db.bulk.update)."
  input {
    int notification_id?=0
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    var $marked { value = 0 }
    conditional {
      if ($input.notification_id > 0) {
        db.get "notification" {
          field_name = "id"
          field_value = $input.notification_id
        } as $n
        precondition ($n != null && $n.user_id == $u.id) {
          error_type = "notfound"
          error = "Notification not found"
        }
        db.edit "notification" {
          field_name = "id"
          field_value = $n.id
          data = { read_at: now }
        }
        var.update $marked { value = 1 }
      }
      else {
        db.query "notification" {
          where = $db.notification.user_id == $u.id && $db.notification.read_at == 0
          return = { type: "list" }
        } as $unread_rows
        foreach ($unread_rows) {
          each as $row {
            db.edit "notification" {
              field_name = "id"
              field_value = $row.id
              data = { read_at: now }
            }
            var.update $marked { value = $marked + 1 }
          }
        }
      }
    }
    var $resp { value = { marked: $marked } }
  }
  response = $resp
  guid = "3zTuAQALkcK0Stjk9kIUO6WkBXQ"
}
