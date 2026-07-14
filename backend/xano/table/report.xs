table "report" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int reporter_id {
      table = "user"
    }
    enum target_kind {
      values = ["post", "comment", "listing", "review", "user", "provider", "message"]
    }
    int target_id
    enum reason {
      values = ["spam", "harassment", "hate_discrimination", "profiling", "misinformation", "unsafe", "illegal", "other"]
    }
    text details?
    enum status?="new" {
      values = ["new", "under_review", "resolved_removed", "resolved_kept"]
    }
    timestamp ack_at?
    int resolved_by?=0
    timestamp resolved_at?
    text resolution_note?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "reporter_id"}, {name: "target_kind"}, {name: "target_id"}]}
    {type: "btree", field: [{name: "status"}]}
    {type: "btree", field: [{name: "target_kind"}, {name: "target_id"}]}
  ]
  guid = "2EL0ODwEX4QYCgwxs6LMTehnNeA"
}
