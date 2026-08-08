function "post_visible" {
  description = "Assert a post is visible to a user (active status + geography/scope resolution + circle membership) and return it. Shared by post_get, comments, reactions, RSVPs, votes."
  input {
    int user_id
    int post_id
  }
  stack {
    db.get "post" {
      field_name = "id"
      field_value = $input.post_id
    } as $p
    precondition ($p != null && $p.status == "active") {
      error_type = "notfound"
      error = "Post not found"
    }
    conditional {
      if ($p.circle_id > 0) {
        db.query "circle_member" {
          where = $db.circle_member.circle_id == $p.circle_id && $db.circle_member.user_id == $input.user_id && $db.circle_member.status == "active"
          return = { type: "exists" }
        } as $in_circle
        precondition ($in_circle == true) {
          error_type = "accessdenied"
          error = "This post is in a private circle"
        }
      }
      else {
        function.run "visible_locality_ids" {
          input = { user_id: $input.user_id }
        } as $vis
        var $allowed { value = false }
        conditional {
          if ($p.locality_id == $vis.home_id) {
            var.update $allowed { value = true }
          }
          elseif ((($vis.adjacent_ids|some:$$ == $p.locality_id) == true) && ($p.scope == "nearby" || $p.scope == "city")) {
            var.update $allowed { value = true }
          }
          elseif ((($vis.city_ids|some:$$ == $p.locality_id) == true) && $p.scope == "city") {
            var.update $allowed { value = true }
          }
        }
        precondition ($allowed == true) {
          error_type = "accessdenied"
          error = "This post is outside your neighbourhood"
        }
      }
    }
  }
  response = $p
  guid = "Me5sp2AtIqJzQ300ZfDgHNvOzPI"
}
