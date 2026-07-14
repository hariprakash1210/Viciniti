query "verification_decide" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Approve/reject a verification request. Residency approval → membership tier resident_verified. Provider-identity approval → provider verified + 30-day trial starts (ASM-036)."
  input {
    int request_id
    bool approve
    text note?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.get "verification_request" {
      field_name = "id"
      field_value = $input.request_id
    } as $req
    precondition ($req != null && $req.status == "pending") {
      error_type = "notfound"
      error = "Request not found or already decided"
    }
    var $new_status { value = "rejected" }
    conditional {
      if ($input.approve == true) {
        var.update $new_status { value = "approved" }
      }
    }
    db.edit "verification_request" {
      field_name = "id"
      field_value = $req.id
      data = { status: $new_status, note: $input.note, reviewed_by: $u.id, reviewed_at: now }
    }
    conditional {
      if ($input.approve == true && $req.kind == "residency") {
        db.get "membership" {
          field_name = "user_id"
          field_value = $req.user_id
        } as $m
        conditional {
          if ($m != null) {
            db.edit "membership" {
              field_name = "id"
              field_value = $m.id
              data = { trust_tier: "resident_verified", tier_method: $req.method, tier_updated_at: now }
            }
          }
        }
        function.run "notify" {
          input = {
            user_id: $req.user_id,
            category: "system",
            title: "You are residency-verified",
            body: "Your neighbourhood identity is confirmed. Your posts and reviews now carry the highest trust badge.",
            ref: null
          }
        } as $nid1
      }
      elseif ($input.approve == true && $req.kind == "provider_identity") {
        db.get "provider_profile" {
          field_name = "user_id"
          field_value = $req.user_id
        } as $p
        conditional {
          if ($p != null) {
            function.run "config_get" {
              input = { key: "trial_days", fallback: 30 }
            } as $trial_days
            var $trial_secs { value = $trial_days * 86400 }
            db.edit "provider_profile" {
              field_name = "id"
              field_value = $p.id
              data = {
                verification_status: "verified",
                verify_method: $req.method,
                subscription_plan: "trial",
                subscription_status: "trial",
                subscription_expires_at: (now|add_secs_to_timestamp:$trial_secs)
              }
            }
          }
        }
        function.run "notify" {
          input = {
            user_id: $req.user_id,
            category: "system",
            title: "Your provider profile is verified",
            body: "You now appear in the verified directory. Your free trial has started.",
            ref: null
          }
        } as $nid2
      }
      else {
        function.run "notify" {
          input = {
            user_id: $req.user_id,
            category: "system",
            title: "Verification request declined",
            body: $input.note,
            ref: null
          }
        } as $nid3
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: ("verification_" ~ $new_status), entity: "verification_request", entity_id: $req.id, meta: { kind: $req.kind } }
    } as $audit_id
    var $resp { value = { status: $new_status } }
  }
  response = $resp
  guid = "nebFPkiIGyWt491ueq9rfbWO9W4"
}
