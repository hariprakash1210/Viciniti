query "event_rsvp_set" verb=POST {
  api_group = "community"
  auth = "user"
  description = "RSVP to an event post (going/interested/declined). Upserts the caller's RSVP and recomputes cached counts."
  input {
    int post_id
    text status
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    var $valid_status { value = ["going", "interested", "declined"] }
    precondition (($valid_status|some:$$ == $input.status) == true) {
      error_type = "inputerror"
      error = "Invalid RSVP status"
    }
    db.get "event_detail" {
      field_name = "post_id"
      field_value = $p.id
    } as $event
    precondition ($event != null) {
      error_type = "notfound"
      error = "This post is not an event"
    }
    db.query "event_rsvp" {
      where = $db.event_rsvp.event_id == $event.id && $db.event_rsvp.user_id == $u.id
      return = { type: "single" }
    } as $existing
    conditional {
      if ($existing == null) {
        db.add "event_rsvp" {
          data = {
            event_id: $event.id,
            user_id: $u.id,
            status: $input.status
          }
        } as $r
      }
      else {
        db.edit "event_rsvp" {
          field_name = "id"
          field_value = $existing.id
          data = { status: $input.status }
        }
      }
    }
    db.query "event_rsvp" {
      where = $db.event_rsvp.event_id == $event.id && $db.event_rsvp.status == "going"
      return = { type: "count" }
    } as $going
    db.query "event_rsvp" {
      where = $db.event_rsvp.event_id == $event.id && $db.event_rsvp.status == "interested"
      return = { type: "count" }
    } as $interested
    db.edit "event_detail" {
      field_name = "id"
      field_value = $event.id
      data = { going_count: $going, interested_count: $interested }
    }
    var $resp { value = { my_status: $input.status, going_count: $going, interested_count: $interested } }
  }
  response = $resp
  guid = "o5Y2735fg5u_JusWYj9qsEDVoLA"
}
