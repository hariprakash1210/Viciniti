table "provider_category_map" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int provider_id {
      table = "provider_profile"
    }
    int category_id {
      table = "provider_category"
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "provider_id"}, {name: "category_id"}]}
    {type: "btree", field: [{name: "category_id"}]}
  ]
  guid = "FhKuxbHcwaRFbRuuAJRonUuAVaA"
}
