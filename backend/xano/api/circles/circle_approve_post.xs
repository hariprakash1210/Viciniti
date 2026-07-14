query "circle_approve" verb=POST {
  api_group = "circles"
  auth = "user"
  description = "Circle admin approves or rejects a pending join request."
  input {
    int circle_id
    int user_id
    bool approve
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "circle" {
      field_name = "id"
      field_value = $input.circle_id
    } as $c
    precondition ($c != null && $c.status == "active") {
      error_type = "notfound"
      error = "Circle not found"
    }
    db.query "circle_member" {
      where = $db.circle_member.circle_id == $c.id && $db.circle_member.user_id == $u.id && $db.circle_member.status == "active" && $db.circle_member.role == "admin"
      return = { type: "exists" }
    } as $is_admin
    precondition ($is_admin == true) {
      error_type = "accessdenied"
      error = "Only circle admins can approve requests"
    }
    db.query "circle_member" {
      where = $db.circle_member.circle_id == $c.id && $db.circle_member.user_id == $input.user_id && $db.circle_member.status == "pending"
      return = { type: "single" }
    } as $pending
    precondition ($pending != null) {
      error_type = "notfound"
      error = "No pending request from that user"
    }
    conditional {
      if ($input.approve == true) {
        db.edit "circle_member" {
          field_name = "id"
          field_value = $pending.id
          data = { status: "active" }
        }
        db.edit "circle" {
          field_name = "id"
          field_value = $c.id
          data = { member_count: $c.member_count + 1 }
        }
        function.run "notify" {
          input = {
            user_id: $input.user_id,
            category: "system",
            title: "You are in! " ~ $c.name ~ " approved your request",
            body: "",
            ref: { kind: "circle", id: $c.id }
          }
        } as $nid
      }
      else {
        db.edit "circle_member" {
          field_name = "id"
          field_value = $pending.id
          data = { status: "removed" }
        }
      }
    }
    var $resp { value = { approved: $input.approve } }
  }
  response = $resp
  guid = "yxMYJecp-Fh00Ww3izwUnXXg-2w"
}
