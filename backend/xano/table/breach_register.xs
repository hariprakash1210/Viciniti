table "breach_register" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text title
    text details
    timestamp detected_at?
    timestamp users_notified_at? {
      description = "DPDP: notify affected users without delay"
    }
    timestamp board_reported_at? {
      description = "DPDP Rules: detailed report to the Data Protection Board within 72h"
    }
    enum status?="open" {
      values = ["open", "closed"]
    }
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
  ]
  guid = "6x9IyU0UPRtlRgk4PjGPGz4HWGU"
}
