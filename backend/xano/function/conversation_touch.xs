function "conversation_touch" {
  description = "Find-or-create the conversation between two users for a context (direct/enquiry/listing + ref). Pair is normalized user_a < user_b to make the unique index deterministic."
  input {
    text kind
    int user_x
    int user_y
    int ref_id?=0
  }
  stack {
    precondition ($input.user_x != $input.user_y) {
      error_type = "inputerror"
      error = "Cannot start a conversation with yourself"
    }
    var $a { value = $input.user_x }
    var $b { value = $input.user_y }
    conditional {
      if ($input.user_x > $input.user_y) {
        var.update $a { value = $input.user_y }
        var.update $b { value = $input.user_x }
      }
    }
    db.query "conversation" {
      where = $db.conversation.user_a == $a && $db.conversation.user_b == $b && $db.conversation.kind == $input.kind && $db.conversation.ref_id == $input.ref_id
      return = { type: "single" }
    } as $convo
    conditional {
      if ($convo == null) {
        db.add "conversation" {
          data = {
            kind: $input.kind,
            user_a: $a,
            user_b: $b,
            ref_id: $input.ref_id,
            last_message_at: 0,
            a_unread: 0,
            b_unread: 0
          }
        } as $created
        var.update $convo { value = $created }
      }
    }
  }
  response = $convo
  guid = "KXR0pQNuwxcAo-caLrECAurPg9s"
}
