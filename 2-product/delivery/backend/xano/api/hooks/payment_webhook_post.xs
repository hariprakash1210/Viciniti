query "payment_webhook" verb=POST {
  api_group = "hooks"
  description = "STUB payment-gateway callback (no gateway integrated — ASM-029). Validates a shared secret against $env.PAYMENT_WEBHOOK_SECRET, records the event to the audit log, and returns received. Subscription activation stays manual (vcnt_admin subscription_set) until the owner picks a gateway."
  input {
    text secret
    json payload?
  }
  stack {
    function.run "config_get" {
      input = { key: "payment_webhook_secret", fallback: "" }
    } as $expected_secret
    precondition ($expected_secret != "") {
      error_type = "accessdenied"
      error = "Webhook not configured"
    }
    precondition ($input.secret == $expected_secret) {
      error_type = "accessdenied"
      error = "Invalid webhook secret"
    }
    function.run "audit_write" {
      input = { actor_id: 0, action: "payment_webhook_received_stub", entity: "webhook", entity_id: 0, meta: $input.payload }
    } as $audit_id
    var $resp { value = { received: true, note: "stub — no gateway integrated" } }
  }
  response = $resp
  guid = "yX_DnRDEGhRo_UlrK6jPQrGym84"
}
