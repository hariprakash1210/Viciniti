table "deletion_request" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    timestamp scheduled_at {
      description = "created_at + deletion_grace_days (config, default 30)"
    }
    enum status?="pending" {
      values = ["pending", "processed"]
    }
    timestamp processed_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "status"}]}
  ]
  guid = "ViYOc6gJKzJ98-tNcb9lLz5gkmw"
}
