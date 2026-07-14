query "post_create" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Create a typed post. Safety posts use the structured incident-not-identity form (ASM-009: no person descriptions). Events and polls create satellite rows in one transaction. Requires community_content consent (DPDP)."
  input {
    text category
    text scope?="locality"
    text title? filters=trim
    text body
    text language?="en"
    int circle_id?=0
    text incident_type?
    timestamp occurred_at?
    text location_text? filters=trim
    text vehicle_desc?
    text property_desc?
    timestamp starts_at?
    timestamp ends_at?
    text venue_text? filters=trim
    text[] poll_options?
    timestamp closes_at?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    function.run "consent_check" {
      input = { user_id: $u.id, purpose: "community_content" }
    } as $consent
    function.run "rate_check" {
      input = { key: ("post:" ~ ($u.id|to_text)), limit: 20, window_secs: 86400 }
    } as $rc
    var $valid_categories { value = ["update", "help", "ask_recommendation", "safety", "lost_found", "event", "poll"] }
    precondition (($valid_categories|some:$$ == $input.category) == true) {
      error_type = "inputerror"
      error = "Invalid category"
    }
    var $valid_scopes { value = ["locality", "nearby", "city"] }
    precondition (($valid_scopes|some:$$ == $input.scope) == true) {
      error_type = "inputerror"
      error = "Invalid scope"
    }
    precondition (($input.body|strlen) >= 2) {
      error_type = "inputerror"
      error = "Post body is too short"
    }
    conditional {
      if ($input.circle_id > 0) {
        db.query "circle_member" {
          where = $db.circle_member.circle_id == $input.circle_id && $db.circle_member.user_id == $u.id && $db.circle_member.status == "active"
          return = { type: "exists" }
        } as $in_circle
        precondition ($in_circle == true) {
          error_type = "accessdenied"
          error = "Join this circle before posting in it"
        }
      }
    }
    conditional {
      if ($input.category == "safety") {
        precondition ($input.incident_type != null && $input.location_text != null && (($input.location_text|strlen) > 0)) {
          error_type = "inputerror"
          error = "Safety posts need incident_type and location_text (structured form)"
        }
      }
      elseif ($input.category == "event") {
        precondition ($input.starts_at != null && $input.venue_text != null && (($input.venue_text|strlen) > 0)) {
          error_type = "inputerror"
          error = "Event posts need starts_at and venue_text"
        }
      }
      elseif ($input.category == "poll") {
        precondition ($input.poll_options != null && (($input.poll_options|count) >= 2) && (($input.poll_options|count) <= 6)) {
          error_type = "inputerror"
          error = "Polls need 2 to 6 options"
        }
      }
    }
    db.transaction {
      stack {
        db.add "post" {
          data = {
            author_id: $u.id,
            locality_id: $m.locality_id,
            circle_id: $input.circle_id,
            category: $input.category,
            scope: $input.scope,
            title: $input.title,
            body: $input.body,
            language: $input.language,
            status: "active",
            comment_count: 0,
            reaction_count: 0,
            edited_at: 0
          }
        } as $post
        conditional {
          if ($input.category == "safety") {
            var $occurred { value = 0 }
            conditional {
              if ($input.occurred_at != null) {
                var.update $occurred { value = $input.occurred_at }
              }
            }
            db.add "safety_detail" {
              data = {
                post_id: $post.id,
                incident_type: $input.incident_type,
                occurred_at: $occurred,
                location_text: $input.location_text,
                what_happened: $input.body,
                vehicle_desc: $input.vehicle_desc,
                property_desc: $input.property_desc
              }
            } as $safety
          }
          elseif ($input.category == "event") {
            var $ends { value = 0 }
            conditional {
              if ($input.ends_at != null) {
                var.update $ends { value = $input.ends_at }
              }
            }
            db.add "event_detail" {
              data = {
                post_id: $post.id,
                starts_at: $input.starts_at,
                ends_at: $ends,
                venue_text: $input.venue_text,
                going_count: 0,
                interested_count: 0
              }
            } as $event
          }
          elseif ($input.category == "poll") {
            var $options { value = [] }
            foreach ($input.poll_options) {
              each as $label {
                var.update $options {
                  value = $options|push:{ key: (($options|count) + 1)|to_text, label: $label }
                }
              }
            }
            var $closes { value = 0 }
            conditional {
              if ($input.closes_at != null) {
                var.update $closes { value = $input.closes_at }
              }
            }
            db.add "poll_detail" {
              data = {
                post_id: $post.id,
                options: $options,
                closes_at: $closes,
                vote_count: 0
              }
            } as $poll
          }
        }
      }
    }
    var $resp { value = $post }
  }
  response = $resp
  guid = "IBzNeCmrQ6GysB8YIosjV1IV_18"
}
