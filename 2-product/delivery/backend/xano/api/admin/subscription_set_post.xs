query "subscription_set" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Manually activate/extend a provider subscription (ASM-027: manual until a payment gateway is chosen). months extends from now or current expiry, whichever is later."
  input {
    int provider_id
    text plan
    int months?=1
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.get "provider_profile" {
      field_name = "id"
      field_value = $input.provider_id
    } as $p
    precondition ($p != null) {
      error_type = "notfound"
      error = "Provider not found"
    }
    precondition ($input.plan == "basic" || $input.plan == "plus") {
      error_type = "inputerror"
      error = "plan must be basic or plus"
    }
    precondition ($input.months >= 1 && $input.months <= 24) {
      error_type = "inputerror"
      error = "months must be 1 to 24"
    }
    var $base { value = now }
    conditional {
      if ($p.subscription_expires_at > 0 && (($p.subscription_expires_at|to_ms) > (now|to_ms))) {
        var.update $base { value = $p.subscription_expires_at }
      }
    }
    var $extend_secs { value = $input.months * 2592000 }
    db.edit "provider_profile" {
      field_name = "id"
      field_value = $p.id
      data = {
        subscription_plan: $input.plan,
        subscription_status: "active",
        subscription_expires_at: ($base|add_secs_to_timestamp:$extend_secs)
      }
    } as $updated
    function.run "notify" {
      input = {
        user_id: $p.user_id,
        category: "system",
        title: "Subscription active: " ~ $input.plan,
        body: "",
        ref: null
      }
    } as $nid
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "subscription_set", entity: "provider_profile", entity_id: $p.id, meta: { plan: $input.plan, months: $input.months } }
    } as $audit_id
    var $resp { value = { plan: $updated.subscription_plan, status: $updated.subscription_status, expires_at: $updated.subscription_expires_at } }
  }
  response = $resp
  guid = "srX-QSGtJ1Tz289o0ggmozX7e2k"
}
