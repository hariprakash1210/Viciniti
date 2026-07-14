query "review_update" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Edit own review (rating/body); aggregates recomputed."
  input {
    int review_id
    int rating?
    text body?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "review" {
      field_name = "id"
      field_value = $input.review_id
    } as $r
    precondition ($r != null && $r.author_id == $u.id && $r.status == "active") {
      error_type = "notfound"
      error = "Review not found"
    }
    var $updates { value = {} }
    conditional {
      if ($input.rating != null) {
        precondition ($input.rating >= 1 && $input.rating <= 5) {
          error_type = "inputerror"
          error = "Rating must be 1 to 5"
        }
        var.update $updates { value = $updates|set:"rating":$input.rating }
      }
    }
    conditional {
      if ($input.body != null) {
        var.update $updates { value = $updates|set:"body":$input.body }
      }
    }
    db.transaction {
      stack {
        db.patch "review" {
          field_name = "id"
          field_value = $r.id
          data = $updates
        } as $updated
        function.run "provider_recompute_rating" {
          input = { provider_id: $r.provider_id }
        } as $agg
      }
    }
    var $resp { value = { review: $updated, aggregates: $agg } }
  }
  response = $resp
  guid = "8khtidIpyP1Ftqj5A4MCpjtYT4s"
}
