query "reaction_set" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Set/replace the caller's reaction on a post (v1 target is posts only — comment/listing reactions reserved for v2). Idempotent via the unique (user,target) index; bumps reaction_count only on first reaction."
  input {
    int post_id
    text kind?="like"
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    var $valid_kinds { value = ["like", "thanks", "helpful"] }
    precondition (($valid_kinds|some:$$ == $input.kind) == true) {
      error_type = "inputerror"
      error = "Invalid reaction kind"
    }
    db.query "reaction" {
      where = $db.reaction.user_id == $u.id && $db.reaction.target_kind == "post" && $db.reaction.target_id == $p.id
      return = { type: "single" }
    } as $existing
    var $count { value = $p.reaction_count }
    conditional {
      if ($existing == null) {
        db.transaction {
          stack {
            db.add "reaction" {
              data = {
                user_id: $u.id,
                target_kind: "post",
                target_id: $p.id,
                kind: $input.kind
              }
            } as $r
            db.edit "post" {
              field_name = "id"
              field_value = $p.id
              data = { reaction_count: $p.reaction_count + 1 }
            }
          }
        }
        var.update $count { value = $p.reaction_count + 1 }
        conditional {
          if ($p.author_id != $u.id) {
            function.run "notify" {
              input = {
                user_id: $p.author_id,
                category: "reaction",
                title: $u.name ~ " reacted to your post",
                body: "",
                ref: { kind: "post", id: $p.id }
              }
            } as $nid
          }
        }
      }
      else {
        db.edit "reaction" {
          field_name = "id"
          field_value = $existing.id
          data = { kind: $input.kind }
        }
      }
    }
    var $resp { value = { reaction_count: $count, my_reaction_kind: $input.kind } }
  }
  response = $resp
  guid = "3XVg6uCebH6QmOPiWRsBF9s2zzo"
}
