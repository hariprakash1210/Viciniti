table "post" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int author_id {
      table = "user"
    }
    int locality_id {
      table = "locality"
    }
    int circle_id?=0
    enum category {
      values = ["update", "help", "ask_recommendation", "safety", "lost_found", "event", "poll"]
    }
    enum scope?="locality" {
      values = ["locality", "nearby", "city"]
    }
    text title? filters=trim
    text body
    text language?="en"
    json images?
    enum status?="active" {
      values = ["active", "hidden", "removed", "deleted"]
    }
    int comment_count?=0
    int reaction_count?=0
    timestamp edited_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "locality_id"}, {name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "author_id"}]}
    {type: "btree", field: [{name: "circle_id"}]}
    {type: "search", lang: "english", field: [{name: "title", op: "A"}, {name: "body", op: "B"}]}
  ]
  guid = "8oE4CLjvbJon9y04mAivSe88iC0"
}
