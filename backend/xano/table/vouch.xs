table "vouch" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int voucher_id {
      table = "user"
    }
    int vouchee_id {
      table = "user"
    }
    int locality_id {
      table = "locality"
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "voucher_id"}, {name: "vouchee_id"}]}
    {type: "btree", field: [{name: "vouchee_id"}]}
  ]
  guid = "oYZBxPjLOO8GArS5QPPgrBCC9vU"
}
