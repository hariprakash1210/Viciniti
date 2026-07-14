table "event_rsvp" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int event_id {
      table = "event_detail"
    }
    int user_id {
      table = "user"
    }
    enum status {
      values = ["going", "interested", "declined"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "event_id"}, {name: "user_id"}]}
  ]
  guid = "O0397BVrcDi0lVGofzGgcJ9KQOs"
}
