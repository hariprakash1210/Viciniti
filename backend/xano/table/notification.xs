table "notification" {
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
    text title
    text body?
    json ref? {
      description = "Deep-link payload, e.g. {kind:'post', id:123}"
    }
    timestamp read_at?
    bool digest_included?=false
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "user_id"}, {name: "created_at", op: "desc"}]}
  ]
  guid = "ErC0FpO60RBjJUkRCGp1eN9zKE0"
}
