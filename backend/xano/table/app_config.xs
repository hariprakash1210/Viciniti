table "app_config" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text key filters=trim|lower
    json value
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "key"}]}
  ]
  guid = "GG62DY2392E5yH9Yh0IJJJFyM8w"
}
