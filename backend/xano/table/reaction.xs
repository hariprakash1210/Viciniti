table "reaction" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    enum target_kind {
      values = ["post", "comment", "listing"]
    }
    int target_id
    enum kind?="like" {
      values = ["like", "thanks", "helpful"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_id"}, {name: "target_kind"}, {name: "target_id"}]}
    {type: "btree", field: [{name: "target_kind"}, {name: "target_id"}]}
  ]
  guid = "xJCUvPGLOmPXRpjzCNkJfzrdq_Q"
}
