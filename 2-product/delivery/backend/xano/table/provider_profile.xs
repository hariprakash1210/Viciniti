table "provider_profile" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    int user_id {
      table = "user"
    }
    text display_name filters=trim
    text bio?
    int years_experience?=0
    bool phone_public?=false
    bool whatsapp_available?=false
    enum verification_status?="unverified" {
      values = ["unverified", "pending", "verified"]
    }
    enum verify_method?="none" {
      values = ["none", "document", "digilocker", "admin"]
    }
    enum status?="active" {
      values = ["active", "paused", "suspended"]
    }
    decimal avg_rating?=0
    int review_count?=0
    int enquiry_count?=0
    enum subscription_plan?="none" {
      values = ["none", "trial", "basic", "plus"]
    }
    enum subscription_status?="none" {
      values = ["none", "trial", "active", "grace", "expired"]
    }
    timestamp subscription_expires_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree|unique", field: [{name: "user_id"}]}
    {type: "btree", field: [{name: "verification_status"}]}
    {type: "search", lang: "english", field: [{name: "display_name", op: "A"}, {name: "bio", op: "B"}]}
  ]
  guid = "cPN9lqFuiv-yPKldWMa8fBuuNCc"
}
