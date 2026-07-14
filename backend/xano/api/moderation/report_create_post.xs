query "report_create" verb=POST {
  api_group = "moderation"
  auth = "user"
  description = "Report content or a user. One report per reporter per target. Acknowledged on receipt (IT Rules 24h SLA). At config report_autohide_n distinct reports, content targets are auto-hidden pending review."
  input {
    text target_kind
    int target_id
    text reason
    text details?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    var $valid_kinds { value = ["post", "comment", "listing", "review", "user", "provider", "message"] }
    precondition (($valid_kinds|some:$$ == $input.target_kind) == true) {
      error_type = "inputerror"
      error = "Invalid target kind"
    }
    var $valid_reasons { value = ["spam", "harassment", "hate_discrimination", "profiling", "misinformation", "unsafe", "illegal", "other"] }
    precondition (($valid_reasons|some:$$ == $input.reason) == true) {
      error_type = "inputerror"
      error = "Invalid reason"
    }
    db.query "report" {
      where = $db.report.reporter_id == $u.id && $db.report.target_kind == $input.target_kind && $db.report.target_id == $input.target_id
      return = { type: "exists" }
    } as $already
    precondition ($already == false) {
      error_type = "inputerror"
      error = "You have already reported this"
    }
    db.add "report" {
      data = {
        reporter_id: $u.id,
        target_kind: $input.target_kind,
        target_id: $input.target_id,
        reason: $input.reason,
        details: $input.details,
        status: "new",
        ack_at: now,
        resolved_by: 0,
        resolved_at: 0,
        resolution_note: ""
      }
    } as $report
    function.run "config_get" {
      input = { key: "report_autohide_n", fallback: 3 }
    } as $threshold
    db.query "report" {
      where = $db.report.target_kind == $input.target_kind && $db.report.target_id == $input.target_id && $db.report.status != "resolved_kept"
      return = { type: "count" }
    } as $report_count
    var $auto_hidden { value = false }
    conditional {
      if ($report_count >= $threshold) {
        switch ($input.target_kind) {
          case ("post") {
            db.edit "post" {
              field_name = "id"
              field_value = $input.target_id
              data = { status: "hidden" }
            }
            var.update $auto_hidden { value = true }
          } break
          case ("comment") {
            db.edit "comment" {
              field_name = "id"
              field_value = $input.target_id
              data = { status: "hidden" }
            }
            var.update $auto_hidden { value = true }
          } break
          case ("listing") {
            db.edit "listing" {
              field_name = "id"
              field_value = $input.target_id
              data = { status: "removed" }
            }
            var.update $auto_hidden { value = true }
          } break
          case ("review") {
            db.edit "review" {
              field_name = "id"
              field_value = $input.target_id
              data = { status: "hidden" }
            }
            var.update $auto_hidden { value = true }
          } break
          default {
          }
        }
        conditional {
          if ($auto_hidden == true) {
            db.add "moderation_action" {
              data = {
                actor_id: 0,
                target_kind: $input.target_kind,
                target_id: $input.target_id,
                action: "hide",
                reason: "auto-hide at report threshold",
                report_id: $report.id
              }
            } as $ma
          }
        }
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "report_create", entity: "report", entity_id: $report.id, meta: { kind: $input.target_kind, reason: $input.reason } }
    } as $audit_id
    var $resp { value = { reported: true, auto_hidden: $auto_hidden } }
  }
  response = $resp
  guid = "eXL8Galp1if9nesl4Fewb401skU"
}
