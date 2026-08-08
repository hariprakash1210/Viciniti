table "circle_member" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int circle_id {
      table = "circle"
    }
    int user_id {
      table = "user"
    }
    enum role?="member" {
      values = ["member", "admin"]
    }
    enum status?="active" {
      values = ["active", "pending", "removed", "left"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "circle_id"}, {name: "user_id"}]}
    {type: "btree", field: [{name: "user_id"}]}
  ]
  guid = "wNtse6nUq0JVIArd2GjsIPouwk8"
}
