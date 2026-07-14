query "report_act" verb=POST {
  api_group = "moderation"
  auth = "user"
  description = "Moderator resolves a report: dismiss (keep content), remove (take down), restore (undo a hide), warn (notify author). Every action lands in moderation_action + audit_log."
  input {
    int report_id
    text action
    text note?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_moderator" {
      input = { user_id: $u.id }
    } as $mod
    db.get "report" {
      field_name = "id"
      field_value = $input.report_id
    } as $r
    precondition ($r != null && ($r.status == "new" || $r.status == "under_review")) {
      error_type = "notfound"
      error = "Report not found or already resolved"
    }
    var $valid_actions { value = ["dismiss", "remove", "restore", "warn"] }
    precondition (($valid_actions|some:$$ == $input.action) == true) {
      error_type = "inputerror"
      error = "Invalid action"
    }
    var $target_status { value = "" }
    var $report_status { value = "resolved_kept" }
    conditional {
      if ($input.action == "remove") {
        var.update $target_status { value = "removed" }
        var.update $report_status { value = "resolved_removed" }
      }
      elseif ($input.action == "restore") {
        var.update $target_status { value = "active" }
      }
    }
    conditional {
      if ($target_status != "") {
        switch ($r.target_kind) {
          case ("post") {
            db.edit "post" {
              field_name = "id"
              field_value = $r.target_id
              data = { status: $target_status }
            }
          } break
          case ("comment") {
            db.edit "comment" {
              field_name = "id"
              field_value = $r.target_id
              data = { status: $target_status }
            }
          } break
          case ("listing") {
            db.edit "listing" {
              field_name = "id"
              field_value = $r.target_id
              data = { status: $target_status }
            }
          } break
          case ("review") {
            db.edit "review" {
              field_name = "id"
              field_value = $r.target_id
              data = { status: $target_status }
            }
          } break
          default {
          }
        }
      }
    }
    var $mod_action { value = "warn" }
    conditional {
      if ($input.action == "remove") {
        var.update $mod_action { value = "remove" }
      }
      elseif ($input.action == "restore") {
        var.update $mod_action { value = "restore" }
      }
      elseif ($input.action == "dismiss") {
        var.update $mod_action { value = "restore" }
      }
    }
    db.add "moderation_action" {
      data = {
        actor_id: $u.id,
        target_kind: $r.target_kind,
        target_id: $r.target_id,
        action: $mod_action,
        reason: $input.note,
        report_id: $r.id
      }
    } as $ma
    db.edit "report" {
      field_name = "id"
      field_value = $r.id
      data = {
        status: $report_status,
        resolved_by: $u.id,
        resolved_at: now,
        resolution_note: $input.note
      }
    } as $resolved
    function.run "audit_write" {
      input = { actor_id: $u.id, action: ("report_" ~ $input.action), entity: "report", entity_id: $r.id, meta: { target_kind: $r.target_kind, target_id: $r.target_id } }
    } as $audit_id
    var $resp { value = $resolved }
  }
  response = $resp
  guid = "Qfvubb29uALDvypcyMZW4zAqVq0"
}
