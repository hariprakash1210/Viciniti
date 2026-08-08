query "comment_create" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Comment on a visible post; bumps the post's comment_count in-transaction and notifies the author (comment_reply)."
  input {
    int post_id
    text body
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    function.run "consent_check" {
      input = { user_id: $u.id, purpose: "community_content" }
    } as $consent
    precondition (($input.body|strlen) >= 1) {
      error_type = "inputerror"
      error = "Comment cannot be empty"
    }
    function.run "rate_check" {
      input = { key: ("cmt:" ~ ($u.id|to_text)), limit: 60, window_secs: 3600 }
    } as $rc
    db.transaction {
      stack {
        db.add "comment" {
          data = {
            post_id: $p.id,
            author_id: $u.id,
            body: $input.body,
            status: "active",
            edited_at: 0
          }
        } as $comment
        db.edit "post" {
          field_name = "id"
          field_value = $p.id
          data = { comment_count: $p.comment_count + 1 }
        }
      }
    }
    conditional {
      if ($p.author_id != $u.id) {
        function.run "notify" {
          input = {
            user_id: $p.author_id,
            category: "comment_reply",
            title: $u.name ~ " commented on your post",
            body: ($input.body|substr:0:120),
            ref: { kind: "post", id: $p.id }
          }
        } as $nid
      }
    }
    var $resp { value = $comment }
  }
  response = $resp
  guid = "cBzFknrubJOVAOp7MFgYpIusBWg"
}
