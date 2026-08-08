query "message_send" verb=POST {
  api_group = "messages"
  auth = "user"
  description = "Send a message in a conversation (or auto-open one with other_user_id). Bumps the recipient's unread counter and notifies them."
  input {
    int conversation_id?=0
    int other_user_id?=0
    text body
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    precondition (($input.body|strlen) >= 1) {
      error_type = "inputerror"
      error = "Message cannot be empty"
    }
    function.run "rate_check" {
      input = { key: ("msg:" ~ ($u.id|to_text)), limit: 200, window_secs: 86400 }
    } as $rc
    var $convo { value = null }
    conditional {
      if ($input.conversation_id > 0) {
        db.get "conversation" {
          field_name = "id"
          field_value = $input.conversation_id
        } as $found
        precondition ($found != null && ($found.user_a == $u.id || $found.user_b == $u.id)) {
          error_type = "notfound"
          error = "Conversation not found"
        }
        var.update $convo { value = $found }
      }
      else {
        precondition ($input.other_user_id > 0) {
          error_type = "inputerror"
          error = "Provide conversation_id or other_user_id"
        }
        db.get "user" {
          field_name = "id"
          field_value = $input.other_user_id
        } as $other
        precondition ($other != null && $other.status == "active") {
          error_type = "notfound"
          error = "User not found"
        }
        function.run "conversation_touch" {
          input = { kind: "direct", user_x: $u.id, user_y: $input.other_user_id, ref_id: 0 }
        } as $touched
        var.update $convo { value = $touched }
      }
    }
    var $recipient_id { value = $convo.user_a }
    conditional {
      if ($convo.user_a == $u.id) {
        var.update $recipient_id { value = $convo.user_b }
      }
    }
    db.transaction {
      stack {
        db.add "message" {
          data = {
            conversation_id: $convo.id,
            sender_id: $u.id,
            body: $input.body,
            read_at: 0
          }
        } as $msg
        conditional {
          if ($convo.user_a == $u.id) {
            db.edit "conversation" {
              field_name = "id"
              field_value = $convo.id
              data = { last_message_at: now, b_unread: $convo.b_unread + 1 }
            }
          }
          else {
            db.edit "conversation" {
              field_name = "id"
              field_value = $convo.id
              data = { last_message_at: now, a_unread: $convo.a_unread + 1 }
            }
          }
        }
      }
    }
    function.run "notify" {
      input = {
        user_id: $recipient_id,
        category: "message",
        title: $u.name ~ " sent you a message",
        body: ($input.body|substr:0:100),
        ref: { kind: "conversation", id: $convo.id }
      }
    } as $nid
    var $resp { value = $msg }
  }
  response = $resp
  guid = "dsK4nGSpxLgrUq7EcS59u94is-M"
}
