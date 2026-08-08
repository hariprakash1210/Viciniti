query "review_create" verb=POST {
  api_group = "providers"
  auth = "user"
  description = "Review a provider — the trust product (ASM-017): vouched+ members only, home locality must be in (or adjacent to) the provider's service areas, one review per author (edit via review_update). Aggregates recomputed in-transaction."
  input {
    int provider_id
    int rating
    text body?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_tier" {
      input = { user_id: $u.id, min_tier: "vouched" }
    } as $m
    db.get "provider_profile" {
      field_name = "id"
      field_value = $input.provider_id
    } as $p
    precondition ($p != null && $p.status != "suspended") {
      error_type = "notfound"
      error = "Provider not found"
    }
    precondition ($p.user_id != $u.id) {
      error_type = "inputerror"
      error = "You cannot review yourself"
    }
    precondition ($input.rating >= 1 && $input.rating <= 5) {
      error_type = "inputerror"
      error = "Rating must be 1 to 5"
    }
    db.query "provider_area" {
      where = $db.provider_area.provider_id == $p.id
      return = { type: "list" }
    } as $area_rows
    var $area_ids { value = ($area_rows|map:$$.locality_id) }
    function.run "visible_locality_ids" {
      input = { user_id: $u.id }
    } as $vis
    var $in_area { value = ($area_ids|some:$$ == $vis.home_id) }
    conditional {
      if ($in_area == false) {
        foreach ($vis.adjacent_ids) {
          each as $adj_id {
            conditional {
              if (`($area_ids|some:$$ == $adj_id) == true`) {
                var.update $in_area { value = true }
              }
            }
          }
        }
      }
    }
    precondition ($in_area == true) {
      error_type = "accessdenied"
      error = "You can only review providers serving your area"
    }
    db.query "review" {
      where = $db.review.provider_id == $p.id && $db.review.author_id == $u.id
      return = { type: "exists" }
    } as $already
    precondition ($already == false) {
      error_type = "inputerror"
      error = "You already reviewed this provider — edit your review instead"
    }
    db.transaction {
      stack {
        db.add "review" {
          data = {
            provider_id: $p.id,
            author_id: $u.id,
            rating: $input.rating,
            body: $input.body,
            status: "active",
            provider_response: "",
            responded_at: 0
          }
        } as $review
        function.run "provider_recompute_rating" {
          input = { provider_id: $p.id }
        } as $agg
      }
    }
    function.run "notify" {
      input = {
        user_id: $p.user_id,
        category: "review",
        title: "New review from a verified neighbour",
        body: ($input.rating|to_text) ~ " stars",
        ref: { kind: "provider", id: $p.id }
      }
    } as $nid
    var $resp { value = { review: $review, aggregates: $agg } }
  }
  response = $resp
  guid = "KE6JNXik_JSaE79J6Dn1VMW6mIs"
}
