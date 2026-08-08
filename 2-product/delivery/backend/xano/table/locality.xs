table "locality" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text name filters=trim
    enum kind {
      values = ["society", "locality", "town"]
    }
    text city filters=trim
    text state filters=trim
    text pincode? filters=trim
    geo_point center?
    int radius_m?=2000
    enum status?="pilot" {
      values = ["pilot", "active"]
    }
    text description?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "city"}]}
    {type: "btree", field: [{name: "pincode"}]}
  ]
  guid = "a6bWsI-KwBuTWIgrtbJJ_GignNg"
}
