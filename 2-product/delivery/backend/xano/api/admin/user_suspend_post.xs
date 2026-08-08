query "user_suspend" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Suspend or reinstate a user account (platform admin; audited as a moderation action)."
  input {
    int user_id
    bool suspend
    text reason?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    precondition ($input.user_id != $u.id) {
      error_type = "inputerror"
      error = "You cannot suspend yourself"
    }
    db.get "user" {
      field_name = "id"
      field_value = $input.user_id
    } as $target
    precondition ($target != null && $target.status != "deleted") {
      error_type = "notfound"
      error = "User not found"
    }
    var $new_status { value = "active" }
    var $action { value = "unsuspend_user" }
    conditional {
      if ($input.suspend == true) {
        var.update $new_status { value = "suspended" }
        var.update $action { value = "suspend_user" }
      }
    }
    db.edit "user" {
      field_name = "id"
      field_value = $target.id
      data = { status: $new_status }
    }
    db.add "moderation_action" {
      data = {
        actor_id: $u.id,
        target_kind: "user",
        target_id: $target.id,
        action: $action,
        reason: $input.reason,
        report_id: 0
      }
    } as $ma
    function.run "audit_write" {
      input = { actor_id: $u.id, action: $action, entity: "user", entity_id: $target.id, meta: null }
    } as $audit_id
    var $resp { value = { user_id: $target.id, status: $new_status } }
  }
  response = $resp
  guid = "fbCHrdYqex8B8aZKv8xa5hgM4jk"
}
