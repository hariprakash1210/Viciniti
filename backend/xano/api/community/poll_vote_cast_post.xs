query "poll_vote_cast" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Cast a single vote on a poll post (one per member, no changes in v1). Returns the live tally."
  input {
    int post_id
    text option_key
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    db.get "poll_detail" {
      field_name = "post_id"
      field_value = $p.id
    } as $poll
    precondition ($poll != null) {
      error_type = "notfound"
      error = "This post is not a poll"
    }
    conditional {
      if ($poll.closes_at > 0) {
        precondition (($poll.closes_at|to_ms) > (now|to_ms)) {
          error_type = "inputerror"
          error = "This poll is closed"
        }
      }
    }
    precondition (($poll.options|some:$$.key == $input.option_key) == true) {
      error_type = "inputerror"
      error = "Invalid option"
    }
    db.query "poll_vote" {
      where = $db.poll_vote.poll_id == $poll.id && $db.poll_vote.user_id == $u.id
      return = { type: "single" }
    } as $existing
    precondition ($existing == null) {
      error_type = "inputerror"
      error = "You have already voted on this poll"
    }
    db.transaction {
      stack {
        db.add "poll_vote" {
          data = {
            poll_id: $poll.id,
            user_id: $u.id,
            option_key: $input.option_key
          }
        } as $v
        db.edit "poll_detail" {
          field_name = "id"
          field_value = $poll.id
          data = { vote_count: $poll.vote_count + 1 }
        }
      }
    }
    db.query "poll_vote" {
      where = $db.poll_vote.poll_id == $poll.id
      return = { type: "list" }
    } as $votes
    var $tally { value = [] }
    foreach ($poll.options) {
      each as $opt {
        var $opt_count { value = (($votes|filter:$$.option_key == $opt.key)|count) }
        var.update $tally {
          value = $tally|push:{ key: $opt.key, label: $opt.label, votes: $opt_count }
        }
      }
    }
    var $resp { value = { voted: $input.option_key, tally: $tally, vote_count: ($votes|count) } }
  }
  response = $resp
  guid = "IdROn5abb-RnoPUoqI8qeNVwax4"
}
