query "conversation_open" verb=POST {
  api_group = "messages"
  auth = "user"
  description = "Open (find-or-create) a direct conversation with another active user."
  input {
    int other_user_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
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
    } as $convo
    var $resp { value = $convo }
  }
  response = $resp
  guid = "hoRD02Ovmw3uEdGrZEu0JLQn8Ko"
}
