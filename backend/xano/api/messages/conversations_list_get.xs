query "conversations_list" verb=GET {
  api_group = "messages"
  auth = "user"
  description = "Caller's conversations, most recent activity first, with the other participant and unread count."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "conversation" {
      where = $db.conversation.user_a == $u.id || $db.conversation.user_b == $u.id
      return = { type: "list" }
    } as $rows
    var $sorted { value = ($rows|sort:"last_message_at":"decimal":true) }
    var $items { value = [] }
    foreach ($sorted) {
      each as $c {
        var $other_id { value = $c.user_a }
        var $my_unread { value = $c.a_unread }
        conditional {
          if (`$c.user_a == $u.id`) {
            var.update $other_id { value = $c.user_b }
            var.update $my_unread { value = $c.a_unread }
          }
          else {
            var.update $other_id { value = $c.user_a }
            var.update $my_unread { value = $c.b_unread }
          }
        }
        db.get "user" {
          field_name = "id"
          field_value = $other_id
        } as $other
        var.update $items {
          value = $items|push:{
            conversation: $c,
            other: { id: $other.id, name: $other.name, avatar: $other.avatar },
            unread: $my_unread
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($items|count) } }
  }
  response = $resp
  guid = "ja3g92I-3-gIaIraLPczM-FD4-8"
}
