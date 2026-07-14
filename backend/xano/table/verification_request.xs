table "verification_request" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    int membership_id?=0
    enum kind {
      values = ["residency", "provider_identity"]
    }
    enum method {
      values = ["admin_confirm", "document", "digilocker"]
    }
    enum status?="pending" {
      values = ["pending", "approved", "rejected"]
    }
    json evidence_meta? {
      description = "Masked metadata only (doc kind, masked ref). NEVER document images or Aadhaar numbers (DEC-05 / ASM-011)."
    }
    text note?
    int reviewed_by?=0
    timestamp reviewed_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "status"}]}
  ]
  guid = "5ZvH_EJUA1a7-2jjTZSiwt5D348"
}
