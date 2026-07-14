query "circle_join" verb=POST {
  api_group = "circles"
  auth = "user"
  description = "Join a circle: open circles join instantly; private circles create a pending request (circle admin approves). Eligibility follows the circle's scope."
  input {
    int circle_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "circle" {
      field_name = "id"
      field_value = $input.circle_id
    } as $c
    precondition ($c != null && $c.status == "active") {
      error_type = "notfound"
      error = "Circle not found"
    }
    function.run "visible_locality_ids" {
      input = { user_id: $u.id }
    } as $vis
    var $eligible { value = false }
    conditional {
      if ($c.locality_id == $vis.home_id) {
        var.update $eligible { value = true }
      }
      elseif ((($vis.adjacent_ids|some:$$ == $c.locality_id) == true) && ($c.scope == "nearby" || $c.scope == "city")) {
        var.update $eligible { value = true }
      }
      elseif ((($vis.city_ids|some:$$ == $c.locality_id) == true) && $c.scope == "city") {
        var.update $eligible { value = true }
      }
    }
    precondition ($eligible == true) {
      error_type = "accessdenied"
      error = "This circle is outside your area"
    }
    db.query "circle_member" {
      where = $db.circle_member.circle_id == $c.id && $db.circle_member.user_id == $u.id
      return = { type: "single" }
    } as $existing
    var $new_status { value = "active" }
    conditional {
      if ($c.privacy == "private") {
        var.update $new_status { value = "pending" }
      }
    }
    conditional {
      if ($existing != null) {
        precondition ($existing.status != "removed") {
          error_type = "accessdenied"
          error = "You were removed from this circle"
        }
        precondition ($existing.status == "left") {
          error_type = "inputerror"
          error = "You are already in this circle (or awaiting approval)"
        }
        db.edit "circle_member" {
          field_name = "id"
          field_value = $existing.id
          data = { status: $new_status, role: "member" }
        }
      }
      else {
        db.add "circle_member" {
          data = {
            circle_id: $c.id,
            user_id: $u.id,
            role: "member",
            status: $new_status
          }
        } as $cm
      }
    }
    conditional {
      if ($new_status == "active") {
        db.edit "circle" {
          field_name = "id"
          field_value = $c.id
          data = { member_count: $c.member_count + 1 }
        }
      }
      else {
        function.run "notify" {
          input = {
            user_id: $c.created_by,
            category: "system",
            title: $u.name ~ " requested to join " ~ $c.name,
            body: "",
            ref: { kind: "circle", id: $c.id }
          }
        } as $nid
      }
    }
    var $resp { value = { status: $new_status } }
  }
  response = $resp
  guid = "yLdbyOg3iTzTDacQ8QlqXyPHpCI"
}
