query "alert_create" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Create a locality alert (moderator/admin only — ASM-034). Critical severity fans out a notification to every active member of the locality."
  input {
    text severity?="info"
    text title filters=trim
    text body
    timestamp expires_at?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_moderator" {
      input = { user_id: $u.id }
    } as $mod
    var $valid_sev { value = ["info", "warning", "critical"] }
    precondition (($valid_sev|some:$$ == $input.severity) == true) {
      error_type = "inputerror"
      error = "Invalid severity"
    }
    var $expires { value = 0 }
    conditional {
      if ($input.expires_at != null) {
        var.update $expires { value = $input.expires_at }
      }
    }
    db.add "alert" {
      data = {
        locality_id: $mod.locality_id,
        author_id: $u.id,
        severity: $input.severity,
        title: $input.title,
        body: $input.body,
        expires_at: $expires,
        status: "active"
      }
    } as $alert
    conditional {
      if ($input.severity == "critical") {
        function.run "notify_locality" {
          input = {
            locality_id: $mod.locality_id,
            category: "alert",
            title: "CRITICAL: " ~ $input.title,
            body: ($input.body|substr:0:160),
            ref: { kind: "alert", id: $alert.id }
          }
        } as $sent
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "alert_create", entity: "alert", entity_id: $alert.id, meta: { severity: $input.severity } }
    } as $audit_id
    var $resp { value = $alert }
  }
  response = $resp
  guid = "yh1Oxji2pzDDirEuwyw4UqnfAG0"
}
