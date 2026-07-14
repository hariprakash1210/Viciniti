function "anonymize_user" {
  description = "DPDP erasure cascade (ASM-013): strip PII from the account, free the phone slot, deactivate memberships and provider profile. Authored community content is kept but reads as anonymous via the author join."
  input {
    int user_id
  }
  stack {
    db.get "user" {
      field_name = "id"
      field_value = $input.user_id
    } as $u
    precondition ($u != null) {
      error_type = "notfound"
      error = "User not found"
    }
    db.edit "user" {
      field_name = "id"
      field_value = $input.user_id
      data = {
        name: "Former neighbour",
        phone: "del:" ~ ($input.user_id|to_text),
        email: null,
        avatar: null,
        status: "deleted",
        anonymized: true,
        deleted_at: now
      }
    }
    db.query "membership" {
      where = $db.membership.user_id == $input.user_id
      return = { type: "list" }
    } as $memberships
    foreach ($memberships) {
      each as $mem {
        db.edit "membership" {
          field_name = "id"
          field_value = $mem.id
          data = { status: "left", address_label: "" }
        }
      }
    }
    db.get "provider_profile" {
      field_name = "user_id"
      field_value = $input.user_id
    } as $prov
    conditional {
      if ($prov != null) {
        db.edit "provider_profile" {
          field_name = "id"
          field_value = $prov.id
          data = { status: "suspended", display_name: "Removed provider", bio: "" }
        }
      }
    }
    function.run "audit_write" {
      input = {
        actor_id: 0,
        action: "anonymize_user",
        entity: "user",
        entity_id: $input.user_id,
        meta: { reason: "dpdp_erasure" }
      }
    } as $audit_id
    var $resp { value = { anonymized: true } }
  }
  response = $resp
  guid = "FKkMjCsO-0L4V4sHajzb8dJzktk"
}
