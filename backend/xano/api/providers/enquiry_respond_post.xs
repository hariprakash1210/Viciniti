query "enquiry_respond" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Advance an enquiry through its lifecycle. Provider: responded/accepted/declined/completed. Customer: cancelled. Counterpart is notified."
  input {
    int enquiry_id
    text action
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "enquiry" {
      field_name = "id"
      field_value = $input.enquiry_id
    } as $e
    precondition ($e != null) {
      error_type = "notfound"
      error = "Enquiry not found"
    }
    db.get "provider_profile" {
      field_name = "id"
      field_value = $e.provider_id
    } as $p
    var $is_provider { value = ($p != null && $p.user_id == $u.id) }
    var $is_customer { value = ($e.customer_id == $u.id) }
    precondition ($is_provider == true || $is_customer == true) {
      error_type = "accessdenied"
      error = "Not your enquiry"
    }
    var $open_states { value = ["new", "responded", "accepted"] }
    precondition (($open_states|some:$$ == $e.status) == true) {
      error_type = "inputerror"
      error = "This enquiry is already closed"
    }
    var $provider_actions { value = ["responded", "accepted", "declined", "completed"] }
    var $allowed { value = false }
    conditional {
      if ($is_provider == true && (($provider_actions|some:$$ == $input.action) == true)) {
        var.update $allowed { value = true }
      }
      elseif ($is_customer == true && $input.action == "cancelled") {
        var.update $allowed { value = true }
      }
    }
    precondition ($allowed == true) {
      error_type = "inputerror"
      error = "That action is not available to you"
    }
    var $updates { value = { status: $input.action } }
    conditional {
      if ($input.action == "responded" || $input.action == "accepted") {
        conditional {
          if ($e.responded_at == 0) {
            var.update $updates { value = $updates|set:"responded_at":now }
          }
        }
      }
    }
    conditional {
      if ($input.action == "declined" || $input.action == "completed" || $input.action == "cancelled") {
        var.update $updates { value = $updates|set:"closed_at":now }
      }
    }
    db.patch "enquiry" {
      field_name = "id"
      field_value = $e.id
      data = $updates
    } as $updated
    var $notify_user { value = $e.customer_id }
    conditional {
      if ($is_customer == true) {
        var.update $notify_user { value = $p.user_id }
      }
    }
    function.run "notify" {
      input = {
        user_id: $notify_user,
        category: "enquiry",
        title: "Enquiry " ~ $input.action,
        body: "",
        ref: { kind: "enquiry", id: $e.id }
      }
    } as $nid
    var $resp { value = $updated }
  }
  response = $resp
  guid = "9jqpFSzI7VIz7c3zaxdJ9atPzPk"
}
