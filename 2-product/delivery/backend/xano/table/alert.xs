table "alert" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int locality_id {
      table = "locality"
    }
    int author_id {
      table = "user"
    }
    enum severity?="info" {
      values = ["info", "warning", "critical"]
    }
    text title filters=trim
    text body
    timestamp expires_at?
    enum status?="active" {
      values = ["active", "expired", "removed"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "locality_id"}, {name: "created_at", op: "desc"}]}
  ]
  guid = "PlREfktBqcQ-LPOQKeWJIU_6Y9k"
}
