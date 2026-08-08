query "review_respond" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Provider responds to a review — once (ASM-017)."
  input {
    int review_id
    text response
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_provider" {
      input = { user_id: $u.id }
    } as $p
    db.get "review" {
      field_name = "id"
      field_value = $input.review_id
    } as $r
    precondition ($r != null && $r.provider_id == $p.id && $r.status == "active") {
      error_type = "notfound"
      error = "Review not found"
    }
    precondition ($r.responded_at == 0) {
      error_type = "inputerror"
      error = "You have already responded to this review"
    }
    precondition (($input.response|strlen) >= 2) {
      error_type = "inputerror"
      error = "Response is too short"
    }
    db.edit "review" {
      field_name = "id"
      field_value = $r.id
      data = { provider_response: $input.response, responded_at: now }
    } as $updated
    function.run "notify" {
      input = {
        user_id: $r.author_id,
        category: "review",
        title: $p.display_name ~ " responded to your review",
        body: ($input.response|substr:0:120),
        ref: { kind: "provider", id: $p.id }
      }
    } as $nid
    var $resp { value = $updated }
  }
  response = $resp
  guid = "oZHo67Wg61navQMRiwaAWiqrhkM"
}
