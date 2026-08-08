table "comment" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int post_id {
      table = "post"
    }
    int author_id {
      table = "user"
    }
    text body
    enum status?="active" {
      values = ["active", "hidden", "removed", "deleted"]
    }
    timestamp edited_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "post_id"}, {name: "created_at", op: "asc"}]}
    {type: "btree", field: [{name: "author_id"}]}
  ]
  guid = "OVznmeApvNtMMxQGeR7B2jydmXI"
}
