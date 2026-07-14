table "consent_record" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    enum purpose {
      values = ["account_service", "community_content", "provider_directory", "marketing", "analytics"]
    }
    text notice_version
    text language?="en"
    enum status?="granted" {
      values = ["granted", "withdrawn"]
    }
    timestamp withdrawn_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "user_id"}, {name: "purpose"}, {name: "created_at", op: "desc"}]}
  ]
  guid = "WSQzTANwZrt3RAEJ8qOvJ8IwMg0"
}
