query "membership_role_set" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Appoint or demote a locality moderator/admin (platform admin only)."
  input {
    int user_id
    text role
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    var $valid_roles { value = ["member", "moderator", "admin"] }
    precondition (($valid_roles|some:$$ == $input.role) == true) {
      error_type = "inputerror"
      error = "Invalid role"
    }
    db.get "membership" {
      field_name = "user_id"
      field_value = $input.user_id
    } as $m
    precondition ($m != null && $m.status == "active") {
      error_type = "notfound"
      error = "No active membership for that user"
    }
    db.edit "membership" {
      field_name = "id"
      field_value = $m.id
      data = { role: $input.role }
    } as $updated
    function.run "notify" {
      input = {
        user_id: $input.user_id,
        category: "system",
        title: "Your community role is now: " ~ $input.role,
        body: "",
        ref: null
      }
    } as $nid
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "role_set", entity: "membership", entity_id: $m.id, meta: { role: $input.role } }
    } as $audit_id
    var $resp { value = $updated }
  }
  response = $resp
  guid = "K1pHyFqWcW316Txe6vK1snG1QcM"
}
