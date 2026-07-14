function "vouch_apply" {
  description = "Full vouch flow (extracted for testability): voucher must be vouched+, same locality, no duplicate; at config threshold the vouchee is promoted member→vouched. Returns counts + promotion flag."
  input {
    int voucher_id
    int vouchee_id
  }
  stack {
    precondition ($input.voucher_id != $input.vouchee_id) {
      error_type = "inputerror"
      error = "You cannot vouch for yourself"
    }
    function.run "require_tier" {
      input = { user_id: $input.voucher_id, min_tier: "vouched" }
    } as $my_m
    db.get "membership" {
      field_name = "user_id"
      field_value = $input.vouchee_id
    } as $their_m
    precondition ($their_m != null && $their_m.status == "active") {
      error_type = "notfound"
      error = "That user has no active membership"
    }
    precondition ($their_m.locality_id == $my_m.locality_id) {
      error_type = "accessdenied"
      error = "You can only vouch for neighbours in your own locality"
    }
    db.query "vouch" {
      where = $db.vouch.voucher_id == $input.voucher_id && $db.vouch.vouchee_id == $input.vouchee_id
      return = { type: "exists" }
    } as $already
    precondition ($already == false) {
      error_type = "inputerror"
      error = "You have already vouched for this neighbour"
    }
    db.add "vouch" {
      data = {
        voucher_id: $input.voucher_id,
        vouchee_id: $input.vouchee_id,
        locality_id: $my_m.locality_id
      }
    } as $v
    db.query "vouch" {
      where = $db.vouch.vouchee_id == $input.vouchee_id && $db.vouch.locality_id == $my_m.locality_id
      return = { type: "count" }
    } as $vouch_count
    function.run "config_get" {
      input = { key: "vouch_threshold", fallback: 3 }
    } as $threshold
    var $promoted { value = false }
    conditional {
      if ($vouch_count >= $threshold && $their_m.trust_tier == "member") {
        db.edit "membership" {
          field_name = "id"
          field_value = $their_m.id
          data = { trust_tier: "vouched", tier_method: "vouch", tier_updated_at: now }
        }
        var.update $promoted { value = true }
        function.run "notify" {
          input = {
            user_id: $input.vouchee_id,
            category: "system",
            title: "You are now a vouched neighbour",
            body: ($vouch_count|to_text) ~ " verified neighbours vouched for you. You can now review providers and vouch for others.",
            ref: null
          }
        } as $nid
        function.run "audit_write" {
          input = { actor_id: $input.voucher_id, action: "tier_promoted_vouch", entity: "membership", entity_id: $their_m.id, meta: { vouches: $vouch_count } }
        } as $audit_id
      }
    }
    var $resp { value = { vouches: $vouch_count, threshold: $threshold, promoted: $promoted } }
  }
  response = $resp
  guid = "S9jjsMVgIo1Es8ZIqR56FsUfVGM"
}
