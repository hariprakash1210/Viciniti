table "rate_limit" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text key
    timestamp window_start?
    int count?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "key"}]}
  ]
  guid = "eiwZLBGApTOiE3qptskOE1sPilE"
}
