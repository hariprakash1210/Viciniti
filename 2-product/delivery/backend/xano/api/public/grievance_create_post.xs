query "grievance_create" verb=POST {
  api_group = "public"
  description = "IT Rules 2021 grievance intake — any person may file (no auth). Stamps the 24h acknowledgement and 15-day resolution SLA deadlines (ASM-026)."
  input {
    text contact filters=trim
    text subject filters=trim
    text details
  }
  stack {
    precondition (($input.contact|strlen) >= 5) {
      error_type = "inputerror"
      error = "Provide a reachable email or phone"
    }
    function.run "rate_check" {
      input = { key: ("grv:" ~ $input.contact), limit: 5, window_secs: 86400 }
    } as $rc
    db.add "grievance" {
      data = {
        user_id: 0,
        contact: $input.contact,
        subject: $input.subject,
        details: $input.details,
        status: "open",
        ack_due_at: (now|add_secs_to_timestamp:86400),
        resolve_due_at: (now|add_secs_to_timestamp:1296000),
        acknowledged_at: 0,
        resolved_at: 0
      }
    } as $g
    function.run "audit_write" {
      input = { actor_id: 0, action: "grievance_created", entity: "grievance", entity_id: $g.id, meta: null }
    } as $audit_id
    var $resp { value = { id: $g.id, ack_due_at: $g.ack_due_at, resolve_due_at: $g.resolve_due_at } }
  }
  response = $resp
  guid = "5BattuejZkC_wV8ozEQsWaHdxS8"
}
