table "circle" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int locality_id {
      table = "locality"
    }
    text name filters=trim
    text description?
    enum privacy?="open" {
      values = ["open", "private"]
    }
    enum scope?="locality" {
      values = ["locality", "nearby", "city"]
    }
    int created_by {
      table = "user"
    }
    enum status?="active" {
      values = ["active", "archived", "removed"]
    }
    int member_count?=0
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "locality_id"}]}
  ]
  guid = "nG0gDv4BZafse_t-0XU4w_RDiuY"
}
