query "membership_join" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Join (or switch to) a home locality. Switching resets trust to member — residency proof is address-specific (ASM-032). One home locality per user."
  input {
    int locality_id
    text address_label? filters=trim
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "locality" {
      field_name = "id"
      field_value = $input.locality_id
    } as $loc
    precondition ($loc != null) {
      error_type = "notfound"
      error = "Locality not found"
    }
    db.get "membership" {
      field_name = "user_id"
      field_value = $u.id
    } as $existing
    var $m { value = null }
    conditional {
      if ($existing == null) {
        db.add "membership" {
          data = {
            user_id: $u.id,
            locality_id: $input.locality_id,
            address_label: $input.address_label,
            trust_tier: "member",
            role: "member",
            status: "active",
            tier_method: "none",
            tier_updated_at: now
          }
        } as $created
        var.update $m { value = $created }
      }
      else {
        db.edit "membership" {
          field_name = "id"
          field_value = $existing.id
          data = {
            locality_id: $input.locality_id,
            address_label: $input.address_label,
            trust_tier: "member",
            role: "member",
            status: "active",
            tier_method: "none",
            tier_updated_at: now
          }
        } as $switched
        var.update $m { value = $switched }
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "membership_join", entity: "membership", entity_id: $m.id, meta: { locality_id: $input.locality_id } }
    } as $audit_id
    var $resp { value = { membership: $m, locality: $loc } }
  }
  response = $resp
  guid = "Mc7x7P3oaf7EwDUerNJ-NO3-dIE"
}
