query "grievance_update" verb=POST {
  api_group = "moderation"
  auth = "user"
  description = "Grievance officer acknowledges or resolves a grievance (stamps SLA timestamps)."
  input {
    int grievance_id
    text action
    text note?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.get "grievance" {
      field_name = "id"
      field_value = $input.grievance_id
    } as $g
    precondition ($g != null) {
      error_type = "notfound"
      error = "Grievance not found"
    }
    precondition ($input.action == "acknowledge" || $input.action == "resolve") {
      error_type = "inputerror"
      error = "action must be acknowledge or resolve"
    }
    var $updated { value = null }
    conditional {
      if ($input.action == "acknowledge") {
        db.edit "grievance" {
          field_name = "id"
          field_value = $g.id
          data = { status: "acknowledged", acknowledged_at: now, officer_note: $input.note }
        } as $ack
        var.update $updated { value = $ack }
      }
      else {
        db.edit "grievance" {
          field_name = "id"
          field_value = $g.id
          data = { status: "resolved", resolved_at: now, officer_note: $input.note }
        } as $res
        var.update $updated { value = $res }
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: ("grievance_" ~ $input.action), entity: "grievance", entity_id: $g.id, meta: null }
    } as $audit_id
    var $resp { value = $updated }
  }
  response = $resp
  guid = "3KpF6_8aKLFPadq5trgmwzIWwkE"
}
