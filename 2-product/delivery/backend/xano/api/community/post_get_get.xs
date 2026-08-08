query "post_get" verb=GET {
  api_group = "community"
  auth = "user"
  description = "Single post with author, satellite detail (safety/event/poll incl. my RSVP/vote and tallies), and my reaction. Visibility enforced by post_visible."
  input {
    int post_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    db.get "user" {
      field_name = "id"
      field_value = $p.author_id
    } as $author
    db.get "membership" {
      field_name = "user_id"
      field_value = $p.author_id
    } as $author_m
    var $author_tier { value = "member" }
    conditional {
      if ($author_m != null) {
        var.update $author_tier { value = $author_m.trust_tier }
      }
    }
    var $detail { value = null }
    conditional {
      if ($p.category == "safety") {
        db.get "safety_detail" {
          field_name = "post_id"
          field_value = $p.id
        } as $safety
        var.update $detail { value = $safety }
      }
      elseif ($p.category == "event") {
        db.get "event_detail" {
          field_name = "post_id"
          field_value = $p.id
        } as $event
        var $my_rsvp { value = null }
        conditional {
          if ($event != null) {
            db.query "event_rsvp" {
              where = $db.event_rsvp.event_id == $event.id && $db.event_rsvp.user_id == $u.id
              return = { type: "single" }
            } as $rsvp
            var.update $my_rsvp { value = $rsvp }
          }
        }
        var.update $detail { value = { event: $event, my_rsvp: $my_rsvp } }
      }
      elseif ($p.category == "poll") {
        db.get "poll_detail" {
          field_name = "post_id"
          field_value = $p.id
        } as $poll
        var $tally { value = [] }
        var $my_vote { value = null }
        conditional {
          if ($poll != null) {
            db.query "poll_vote" {
              where = $db.poll_vote.poll_id == $poll.id
              return = { type: "list" }
            } as $votes
            foreach ($poll.options) {
              each as $opt {
                var $opt_count { value = (($votes|filter:$$.option_key == $opt.key)|count) }
                var.update $tally {
                  value = $tally|push:{ key: $opt.key, label: $opt.label, votes: $opt_count }
                }
              }
            }
            db.query "poll_vote" {
              where = $db.poll_vote.poll_id == $poll.id && $db.poll_vote.user_id == $u.id
              return = { type: "single" }
            } as $mine
            var.update $my_vote { value = $mine }
          }
        }
        var.update $detail { value = { poll: $poll, tally: $tally, my_vote: $my_vote } }
      }
    }
    db.query "reaction" {
      where = $db.reaction.user_id == $u.id && $db.reaction.target_kind == "post" && $db.reaction.target_id == $p.id
      return = { type: "single" }
    } as $my_reaction
    var $resp {
      value = {
        post: $p,
        author: {
          id: $author.id,
          name: $author.name,
          avatar: $author.avatar,
          trust_tier: $author_tier
        },
        detail: $detail,
        my_reaction: $my_reaction
      }
    }
  }
  response = $resp
  guid = "404MiaBCcuBQ-ocLGhymeGRZSCA"
}
