table "poll_vote" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int poll_id {
      table = "poll_detail"
    }
    int user_id {
      table = "user"
    }
    text option_key
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "poll_id"}, {name: "user_id"}]}
  ]
  guid = "K4_eGBlAvW4xVYrvigXU_BC4kb0"
}
