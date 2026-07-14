query "circle_leave" verb=POST {
  api_group = "circles"
  auth = "user"
  description = "Leave a circle; decrements member_count."
  input {
    int circle_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "circle" {
      field_name = "id"
      field_value = $input.circle_id
    } as $c
    precondition ($c != null) {
      error_type = "notfound"
      error = "Circle not found"
    }
    db.query "circle_member" {
      where = $db.circle_member.circle_id == $c.id && $db.circle_member.user_id == $u.id && $db.circle_member.status == "active"
      return = { type: "single" }
    } as $cm
    precondition ($cm != null) {
      error_type = "inputerror"
      error = "You are not a member of this circle"
    }
    db.edit "circle_member" {
      field_name = "id"
      field_value = $cm.id
      data = { status: "left" }
    }
    conditional {
      if ($c.member_count > 0) {
        db.edit "circle" {
          field_name = "id"
          field_value = $c.id
          data = { member_count: $c.member_count - 1 }
        }
      }
    }
    var $resp { value = { left: true } }
  }
  response = $resp
  guid = "bHeBotRVUJLGR9pquUFM7OaOs_U"
}
