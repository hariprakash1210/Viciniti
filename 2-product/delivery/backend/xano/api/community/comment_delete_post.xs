query "comment_delete" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Soft-delete a comment (author or locality moderator); decrements the post's comment_count."
  input {
    int comment_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "comment" {
      field_name = "id"
      field_value = $input.comment_id
    } as $c
    precondition ($c != null && $c.status == "active") {
      error_type = "notfound"
      error = "Comment not found"
    }
    db.get "post" {
      field_name = "id"
      field_value = $c.post_id
    } as $p
    var $is_author { value = ($c.author_id == $u.id) }
    conditional {
      if ($is_author == false) {
        function.run "require_moderator" {
          input = { user_id: $u.id }
        } as $mod
        precondition ($p != null && $mod.locality_id == $p.locality_id) {
          error_type = "accessdenied"
          error = "You can only moderate your own locality"
        }
        db.add "moderation_action" {
          data = {
            actor_id: $u.id,
            target_kind: "comment",
            target_id: $c.id,
            action: "remove",
            reason: "moderator delete",
            report_id: 0
          }
        } as $ma
      }
    }
    db.transaction {
      stack {
        db.edit "comment" {
          field_name = "id"
          field_value = $c.id
          data = { status: "deleted" }
        }
        conditional {
          if ($p != null && $p.comment_count > 0) {
            db.edit "post" {
              field_name = "id"
              field_value = $p.id
              data = { comment_count: $p.comment_count - 1 }
            }
          }
        }
      }
    }
    var $resp { value = { deleted: true } }
  }
  response = $resp
  guid = "jsMSgffrdeYCHnPzVsVts8YTAgw"
}
