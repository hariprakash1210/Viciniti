query "enquiry_create" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Send a provider an enquiry with a preferred visit window (booking-lite, ASM-018). No payment, no commission. Bumps the provider's enquiry counter and notifies them."
  input {
    int provider_id
    int category_id?=0
    text message
    text preferred_window?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    db.get "provider_profile" {
      field_name = "id"
      field_value = $input.provider_id
    } as $p
    precondition ($p != null && $p.status == "active") {
      error_type = "notfound"
      error = "Provider not found or not taking enquiries"
    }
    precondition ($p.user_id != $u.id) {
      error_type = "inputerror"
      error = "You cannot enquire with yourself"
    }
    precondition (($input.message|strlen) >= 5) {
      error_type = "inputerror"
      error = "Describe what you need (a few words at least)"
    }
    function.run "rate_check" {
      input = { key: ("enq:" ~ ($u.id|to_text)), limit: 10, window_secs: 86400 }
    } as $rc
    db.transaction {
      stack {
        db.add "enquiry" {
          data = {
            customer_id: $u.id,
            provider_id: $p.id,
            category_id: $input.category_id,
            message: $input.message,
            preferred_window: $input.preferred_window,
            locality_id: $m.locality_id,
            status: "new",
            responded_at: 0,
            closed_at: 0
          }
        } as $enquiry
        db.edit "provider_profile" {
          field_name = "id"
          field_value = $p.id
          data = { enquiry_count: $p.enquiry_count + 1 }
        }
      }
    }
    function.run "notify" {
      input = {
        user_id: $p.user_id,
        category: "enquiry",
        title: "New enquiry from " ~ $u.name,
        body: ($input.message|substr:0:120),
        ref: { kind: "enquiry", id: $enquiry.id }
      }
    } as $nid
    var $resp { value = $enquiry }
  }
  response = $resp
  guid = "L8FJyWnqs96fViBtBJjT6GWdJQg"
}
