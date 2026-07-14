table "message" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int conversation_id {
      table = "conversation"
    }
    int sender_id {
      table = "user"
    }
    text body
    timestamp read_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "conversation_id"}, {name: "created_at", op: "asc"}]}
  ]
  guid = "tVcFLwnfLg5dw2ZtXq7FFyhhle4"
}
