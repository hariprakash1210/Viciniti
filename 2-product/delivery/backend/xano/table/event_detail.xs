table "event_detail" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int post_id {
      table = "post"
    }
    timestamp starts_at
    timestamp ends_at?
    text venue_text filters=trim
    int going_count?=0
    int interested_count?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "post_id"}]}
    {type: "btree", field: [{name: "starts_at"}]}
  ]
  guid = "i_EIokwZZAbstHRA2_vhdt72PWM"
}
