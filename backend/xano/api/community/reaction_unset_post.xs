query "reaction_unset" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Remove the caller's reaction from a post; decrements reaction_count."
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
    precondition ($p != null) {
      error_type = "notfound"
      error = "Post not found"
    }
    db.query "reaction" {
      where = $db.reaction.user_id == $u.id && $db.reaction.target_kind == "post" && $db.reaction.target_id == $p.id
      return = { type: "single" }
    } as $existing
    var $count { value = $p.reaction_count }
    conditional {
      if ($existing != null) {
        db.transaction {
          stack {
            db.del "reaction" {
              field_name = "id"
              field_value = $existing.id
            }
            conditional {
              if ($p.reaction_count > 0) {
                db.edit "post" {
                  field_name = "id"
                  field_value = $p.id
                  data = { reaction_count: $p.reaction_count - 1 }
                }
              }
            }
          }
        }
        conditional {
          if ($p.reaction_count > 0) {
            var.update $count { value = $p.reaction_count - 1 }
          }
        }
      }
    }
    var $resp { value = { reaction_count: $count } }
  }
  response = $resp
  guid = "E8c6rcA7H3fctHmXWjjehhtX56I"
}
