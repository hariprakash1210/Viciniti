table "poll_detail" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int post_id {
      table = "post"
    }
    json options {
      description = "Array of {key, label}; 2-6 options enforced in the create stack"
    }
    timestamp closes_at?
    int vote_count?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "post_id"}]}
  ]
  guid = "sWtJ81O03LC4bUxpeZ1alcZ2WMQ"
}
