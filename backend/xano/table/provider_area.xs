table "provider_area" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int provider_id {
      table = "provider_profile"
    }
    int locality_id {
      table = "locality"
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "provider_id"}, {name: "locality_id"}]}
    {type: "btree", field: [{name: "locality_id"}]}
  ]
  guid = "Jdx-wmqKUcyrMlsxmYw4PoX--yE"
}
