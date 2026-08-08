table "listing" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int seller_id {
      table = "user"
    }
    int locality_id {
      table = "locality"
    }
    text title filters=trim
    text description
    enum category {
      values = ["furniture", "electronics", "appliances", "vehicles", "books", "kids", "clothing", "home_garden", "sports", "free", "other"]
    }
    decimal price?=0
    enum price_kind?="fixed" {
      values = ["fixed", "negotiable", "free"]
    }
    json images?
    enum scope?="nearby" {
      values = ["locality", "nearby", "city"]
    }
    enum status?="active" {
      values = ["active", "reserved", "sold", "expired", "removed", "deleted"]
    }
    timestamp expires_at?
    timestamp sold_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "locality_id"}, {name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "seller_id"}]}
    {type: "btree", field: [{name: "status"}]}
    {type: "search", lang: "english", field: [{name: "title", op: "A"}, {name: "description", op: "B"}]}
  ]
  guid = "3Iuw3ayKklmb-L9_WWzWbmxQ7QY"
}
