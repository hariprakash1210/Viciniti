function "provider_recompute_rating" {
  description = "Recompute a provider's avg_rating and review_count from active reviews (called after every review write — ASM-014 explicit side effects, no triggers)."
  input {
    int provider_id
  }
  stack {
    db.query "review" {
      where = $db.review.provider_id == $input.provider_id && $db.review.status == "active"
      return = { type: "list" }
    } as $reviews
    var $cnt { value = ($reviews|count) }
    var $avg { value = 0 }
    conditional {
      if ($cnt > 0) {
        var $total { value = (($reviews|map:$$.rating)|sum) }
        var.update $avg { value = (($total / $cnt)|round:2) }
      }
    }
    db.edit "provider_profile" {
      field_name = "id"
      field_value = $input.provider_id
      data = { avg_rating: $avg, review_count: $cnt }
    }
    var $resp { value = { avg_rating: $avg, review_count: $cnt } }
  }
  response = $resp
  guid = "WZhC_uupVN7404wx82L--OGSEbs"
}
