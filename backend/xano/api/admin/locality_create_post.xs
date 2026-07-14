query "locality_create" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Create a locality (platform-authored boundaries — ASM-008). kind: society (gated), locality (open area), town (whole small town)."
  input {
    text name filters=trim
    text kind
    text city filters=trim
    text state filters=trim
    text pincode? filters=trim
    int radius_m?=2000
    text description?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    var $valid_kinds { value = ["society", "locality", "town"] }
    precondition (($valid_kinds|some:$$ == $input.kind) == true) {
      error_type = "inputerror"
      error = "kind must be society, locality, or town"
    }
    db.add "locality" {
      data = {
        name: $input.name,
        kind: $input.kind,
        city: $input.city,
        state: $input.state,
        pincode: $input.pincode,
        radius_m: $input.radius_m,
        status: "pilot",
        description: $input.description
      }
    } as $loc
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "locality_create", entity: "locality", entity_id: $loc.id, meta: null }
    } as $audit_id
    var $resp { value = $loc }
  }
  response = $resp
  guid = "viAnBr6THIvXT0Xu9AtHHwjJIJU"
}
