table "user" {
  auth = true
  schema {
    int id
    timestamp created_at?=now
    text phone filters=trim {
      description = "E.164-ish phone, unique identity; rewritten to del:<id> on anonymize"
      sensitive = true
    }
    text name filters=trim
    text? email? filters=trim|lower {
      sensitive = true
    }
    image avatar?
    text language?="en"
    enum status?="active" {
      values = ["active", "suspended", "deleted"]
    }
    bool is_platform_admin?=false
    bool age_confirmed?=false
    timestamp last_login_at?
    timestamp deleted_at?
    bool anonymized?=false
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "phone"}]}
    {type: "btree", field: [{name: "status"}]}
  ]
  guid = "-3WaB0Rag7P-zZLDeh4ErL7mrq0"
}
