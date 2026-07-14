function "audit_write" {
  description = "Append-only audit trail entry (DPDP processing log; moderation and admin actions)."
  input {
    int actor_id?=0
    text action
    text entity
    int entity_id?=0
    json meta?
  }
  stack {
    db.add "audit_log" {
      data = {
        actor_id: $input.actor_id,
        action: $input.action,
        entity: $input.entity,
        entity_id: $input.entity_id,
        meta: $input.meta
      }
    } as $row
  }
  response = $row.id
  guid = "-hrcileH50GTmjzokutbZDxDVyc"
}
