table "audit_log" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int actor_id?=0
    text action
    text entity
    int entity_id?=0
    json meta?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "entity"}, {name: "entity_id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
  guid = "ZbvpPHcZYuw8bYCwxjONgnKl04Q"
}
