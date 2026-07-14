query "provider_apply" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Become a provider: creates the provider profile (unverified; identity verification via verification_apply; trial starts at verification — ASM-036). Requires provider_directory consent."
  input {
    text display_name filters=trim
    text bio?
    int years_experience?=0
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    function.run "consent_check" {
      input = { user_id: $u.id, purpose: "provider_directory" }
    } as $consent
    db.get "provider_profile" {
      field_name = "user_id"
      field_value = $u.id
    } as $existing
    precondition ($existing == null) {
      error_type = "inputerror"
      error = "You already have a provider profile"
    }
    precondition (($input.display_name|strlen) >= 3) {
      error_type = "inputerror"
      error = "Display name is too short"
    }
    db.add "provider_profile" {
      data = {
        user_id: $u.id,
        display_name: $input.display_name,
        bio: $input.bio,
        years_experience: $input.years_experience,
        phone_public: false,
        whatsapp_available: false,
        verification_status: "unverified",
        verify_method: "none",
        status: "active",
        avg_rating: 0,
        review_count: 0,
        enquiry_count: 0,
        subscription_plan: "none",
        subscription_status: "none",
        subscription_expires_at: 0
      }
    } as $p
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "provider_apply", entity: "provider_profile", entity_id: $p.id, meta: null }
    } as $audit_id
    var $resp { value = $p }
  }
  response = $resp
  guid = "p1LJUREpO6R5I2OmLxMwdcfD6k8"
}
