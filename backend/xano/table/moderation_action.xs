table "moderation_action" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int actor_id {
      table = "user"
    }
    enum target_kind {
      values = ["post", "comment", "listing", "review", "user", "provider", "message"]
    }
    int target_id
    enum action {
      values = ["hide", "remove", "restore", "warn", "suspend_user", "unsuspend_user"]
    }
    text reason?
    int report_id?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "target_kind"}, {name: "target_id"}]}
    {type: "btree", field: [{name: "actor_id"}]}
  ]
  guid = "5YSZxD0Z1Jt5oPVGfyWZG7zPbC4"
}
