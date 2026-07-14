query "account_delete_request" verb=POST {
  api_group = "me"
  auth = "user"
  description = "DPDP erasure right: schedule account anonymization after the grace period (config deletion_grace_days, default 30). Idempotent — returns the existing request if one is pending."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "deletion_request" {
      field_name = "user_id"
      field_value = $u.id
    } as $existing
    var $req { value = $existing }
    conditional {
      if ($existing == null) {
        function.run "config_get" {
          input = { key: "deletion_grace_days", fallback: 30 }
        } as $grace_days
        var $grace_secs { value = $grace_days * 86400 }
        db.add "deletion_request" {
          data = {
            user_id: $u.id,
            scheduled_at: (now|add_secs_to_timestamp:$grace_secs),
            status: "pending",
            processed_at: 0
          }
        } as $created
        var.update $req { value = $created }
        function.run "audit_write" {
          input = { actor_id: $u.id, action: "deletion_requested", entity: "user", entity_id: $u.id, meta: null }
        } as $audit_id
      }
    }
    var $resp { value = { scheduled_at: $req.scheduled_at, status: $req.status } }
  }
  response = $resp
  guid = "BDEpYrT2KlDbaJowxbkQ70fvRh4"
}
