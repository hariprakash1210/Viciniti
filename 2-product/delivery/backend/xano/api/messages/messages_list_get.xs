query "messages_list" verb=GET {
  api_group = "messages"
  auth = "user"
  description = "Messages in a conversation (oldest first, windowed). Marks the other side's messages read and resets the caller's unread counter."
  input {
    int conversation_id
    int offset?=0
    int limit?=50
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "conversation" {
      field_name = "id"
      field_value = $input.conversation_id
    } as $c
    precondition ($c != null && ($c.user_a == $u.id || $c.user_b == $u.id)) {
      error_type = "notfound"
      error = "Conversation not found"
    }
    db.query "message" {
      where = $db.message.conversation_id == $c.id
      sort = { created_at: "asc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    db.query "message" {
      where = $db.message.conversation_id == $c.id && $db.message.sender_id != $u.id && $db.message.read_at == 0
      return = { type: "list" }
    } as $unread_rows
    foreach ($unread_rows) {
      each as $msg {
        db.edit "message" {
          field_name = "id"
          field_value = $msg.id
          data = { read_at: now }
        }
      }
    }
    conditional {
      if ($c.user_a == $u.id) {
        db.edit "conversation" {
          field_name = "id"
          field_value = $c.id
          data = { a_unread: 0 }
        }
      }
      else {
        db.edit "conversation" {
          field_name = "id"
          field_value = $c.id
          data = { b_unread: 0 }
        }
      }
    }
    var $resp { value = { items: $window, total: ($rows|count) } }
  }
  response = $resp
  guid = "OG_XQr8_J_klX_4KsKJRCg3xhNQ"
}
