table "enquiry" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int customer_id {
      table = "user"
    }
    int provider_id {
      table = "provider_profile"
    }
    int category_id?=0
    text message
    text preferred_window? {
      description = "Free-text visit window, e.g. 'weekday evenings after 6' (ASM-018: no slot calendar in v1)"
    }
    int locality_id {
      table = "locality"
    }
    enum status?="new" {
      values = ["new", "responded", "accepted", "declined", "completed", "cancelled", "expired"]
    }
    timestamp responded_at?
    timestamp closed_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "provider_id"}, {name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "customer_id"}]}
    {type: "btree", field: [{name: "status"}]}
  ]
  guid = "RGp7w75pWgqVG1Ngpt9m1-0RUWQ"
}
