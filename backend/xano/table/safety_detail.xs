table "safety_detail" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int post_id {
      table = "post"
    }
    enum incident_type {
      values = ["theft", "attempted_theft", "vandalism", "harassment", "hazard", "water", "power", "traffic", "animal", "fire", "other"]
    }
    timestamp occurred_at?
    text location_text filters=trim
    text what_happened
    text vehicle_desc? {
      description = "Vehicle involved, if any. There are deliberately NO person-description fields (ASM-009)."
    }
    text property_desc?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "post_id"}]}
  ]
  guid = "tgLQTZVtF5IDYziRA5v60zRyfDo"
}
