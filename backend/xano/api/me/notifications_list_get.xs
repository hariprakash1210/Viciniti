query "notifications_list" verb=GET {
  api_group = "me"
  auth = "user"
  description = "In-app notification feed, newest first, in-memory windowed (FB-023: no paging+output)."
  input {
    int offset?=0
    int limit?=30
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "notification" {
      where = $db.notification.user_id == $u.id
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    db.query "notification" {
      where = $db.notification.user_id == $u.id && $db.notification.read_at == 0
      return = { type: "count" }
    } as $unread
    var $resp { value = { items: $window, total: ($rows|count), unread: $unread } }
  }
  response = $resp
  guid = "xPso22GoELASzPFc34LWVOXJf-g"
}
