table "locality_adjacency" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int locality_id {
      table = "locality"
    }
    int adjacent_id {
      table = "locality"
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "locality_id"}, {name: "adjacent_id"}]}
  ]
  guid = "VFGiu1gFe9z2IEMHy8Vsz6p9Dbo"
}
