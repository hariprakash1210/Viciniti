query "verification_apply" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Apply for residency verification (admin/RWA confirm, document, digilocker) or provider identity verification. Evidence is METADATA ONLY — never document images, never Aadhaar numbers (ASM-011/DEC-05). Admin reviews out-of-band and decides via vcnt_admin."
  input {
    text kind
    text method
    json evidence_meta?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    precondition ($input.kind == "residency" || $input.kind == "provider_identity") {
      error_type = "inputerror"
      error = "kind must be residency or provider_identity"
    }
    var $valid_methods { value = ["admin_confirm", "document", "digilocker"] }
    precondition (($valid_methods|some:$$ == $input.method) == true) {
      error_type = "inputerror"
      error = "Invalid method"
    }
    var $membership_id { value = 0 }
    conditional {
      if ($input.kind == "residency") {
        function.run "require_membership" {
          input = { user_id: $u.id }
        } as $m
        precondition ($m.trust_tier != "resident_verified") {
          error_type = "inputerror"
          error = "You are already residency-verified"
        }
        var.update $membership_id { value = $m.id }
      }
      else {
        function.run "require_provider" {
          input = { user_id: $u.id }
        } as $p
        precondition ($p.verification_status != "verified") {
          error_type = "inputerror"
          error = "Your provider identity is already verified"
        }
        db.edit "provider_profile" {
          field_name = "id"
          field_value = $p.id
          data = { verification_status: "pending" }
        }
      }
    }
    db.query "verification_request" {
      where = $db.verification_request.user_id == $u.id && $db.verification_request.kind == $input.kind && $db.verification_request.status == "pending"
      return = { type: "exists" }
    } as $pending
    precondition ($pending == false) {
      error_type = "inputerror"
      error = "You already have a pending request of this kind"
    }
    db.add "verification_request" {
      data = {
        user_id: $u.id,
        membership_id: $membership_id,
        kind: $input.kind,
        method: $input.method,
        status: "pending",
        evidence_meta: $input.evidence_meta,
        note: "",
        reviewed_by: 0,
        reviewed_at: 0
      }
    } as $req
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "verification_apply", entity: "verification_request", entity_id: $req.id, meta: { kind: $input.kind, method: $input.method } }
    } as $audit_id
    var $resp { value = $req }
  }
  response = $resp
  guid = "cFlomzpUvf_spZg_-VFaq4-stNY"
}
