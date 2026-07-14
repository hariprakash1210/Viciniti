query "config_set" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Upsert an app_config key (thresholds, TTLs, notice version)."
  input {
    text key filters=trim|lower
    json value
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.add_or_edit "app_config" {
      field_name = "key"
      field_value = $input.key
      data = { key: $input.key, value: $input.value }
    } as $row
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "config_set", entity: "app_config", entity_id: $row.id, meta: { key: $input.key } }
    } as $audit_id
    var $resp { value = $row }
  }
  response = $resp
  guid = "E3HfITfs8Cg2Og6mXB6CcusBLFA"
}
