query "post_delete" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Soft-delete a post: author always may; locality moderators may (audited as a moderation action)."
  input {
    int post_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "post" {
      field_name = "id"
      field_value = $input.post_id
    } as $p
    precondition ($p != null && $p.status != "deleted") {
      error_type = "notfound"
      error = "Post not found"
    }
    var $is_author { value = ($p.author_id == $u.id) }
    conditional {
      if ($is_author == false) {
        function.run "require_moderator" {
          input = { user_id: $u.id }
        } as $mod
        precondition ($mod.locality_id == $p.locality_id) {
          error_type = "accessdenied"
          error = "You can only moderate your own locality"
        }
        db.add "moderation_action" {
          data = {
            actor_id: $u.id,
            target_kind: "post",
            target_id: $p.id,
            action: "remove",
            reason: "moderator delete",
            report_id: 0
          }
        } as $ma
      }
    }
    db.edit "post" {
      field_name = "id"
      field_value = $p.id
      data = { status: "deleted" }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "post_delete", entity: "post", entity_id: $p.id, meta: null }
    } as $audit_id
    var $resp { value = { deleted: true } }
  }
  response = $resp
  guid = "TD5eeZK1duZyZkHjo6k_LxfsN6c"
}
