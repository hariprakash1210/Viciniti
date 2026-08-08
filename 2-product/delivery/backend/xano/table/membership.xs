table "membership" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    int locality_id {
      table = "locality"
    }
    text address_label? filters=trim {
      description = "Minimal free-text label like a flat number; never exposed in member lists"
      sensitive = true
    }
    enum trust_tier?="member" {
      values = ["member", "vouched", "resident_verified"]
    }
    enum role?="member" {
      values = ["member", "moderator", "admin"]
    }
    enum status?="active" {
      values = ["active", "left", "removed"]
    }
    enum tier_method?="none" {
      values = ["none", "vouch", "admin_confirm", "document", "digilocker"]
    }
    timestamp tier_updated_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "locality_id"}]}
  ]
  guid = "3pOnYKXp4QrRDCRuF_41n83gaKk"
}
