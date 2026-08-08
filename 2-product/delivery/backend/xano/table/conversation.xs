table "conversation" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    enum kind?="direct" {
      values = ["direct", "enquiry", "listing"]
    }
    int user_a {
      table = "user"
      description = "Lower user id of the pair (normalized a < b)"
    }
    int user_b {
      table = "user"
    }
    int ref_id?=0 {
      description = "enquiry id or listing id for contextual conversations; 0 for direct"
    }
    timestamp last_message_at?
    int a_unread?=0
    int b_unread?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_a"}, {name: "user_b"}, {name: "kind"}, {name: "ref_id"}]}
    {type: "btree", field: [{name: "user_b"}]}
  ]
  guid = "PZ460h_0wgI6bohv2pHFp_Q1qG4"
}
