table "review" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int provider_id {
      table = "provider_profile"
    }
    int author_id {
      table = "user"
    }
    int rating {
      description = "1-5, validated in the create/update stacks"
    }
    text body?
    enum status?="active" {
      values = ["active", "hidden", "removed", "deleted"]
    }
    text provider_response?
    timestamp responded_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "provider_id"}, {name: "author_id"}]}
    {type: "btree", field: [{name: "author_id"}]}
  ]
  guid = "tCkAIo5RA604O1EgHO-N0aJcecw"
}
