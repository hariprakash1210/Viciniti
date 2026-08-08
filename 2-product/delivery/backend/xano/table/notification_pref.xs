table "notification_pref" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    enum category {
      values = ["post_activity", "comment_reply", "reaction", "event", "enquiry", "review", "message", "moderation", "alert", "system"]
    }
    enum mode?="immediate" {
      values = ["immediate", "daily", "weekly", "off"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_id"}, {name: "category"}]}
  ]
  guid = "zLh2AJs-DqBN2NxQ7Yh1S9P1ePQ"
}
