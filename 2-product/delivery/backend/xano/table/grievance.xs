table "grievance" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id?=0
    text contact filters=trim {
      description = "Email or phone supplied by the complainant (IT Rules: any person may file)"
      sensitive = true
    }
    text subject filters=trim
    text details
    enum status?="open" {
      values = ["open", "acknowledged", "resolved"]
    }
    timestamp ack_due_at? {
      description = "created_at + 24h (IT Rules 2021 acknowledgement SLA)"
    }
    timestamp resolve_due_at? {
      description = "created_at + 15 days (IT Rules 2021 resolution SLA)"
    }
    timestamp acknowledged_at?
    timestamp resolved_at?
    text officer_note?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "status"}]}
  ]
  guid = "MGdfAxMyxrAEnEDakKS3LFshAGY"
}
