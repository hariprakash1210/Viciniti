query "reviews_list" verb=GET {
  api_group = "providers"
  auth = "user"
  description = "Active reviews for a provider, newest first, authors enriched with trust badge."
  input {
    int provider_id
    int offset?=0
    int limit?=20
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "review" {
      where = $db.review.provider_id == $input.provider_id && $db.review.status == "active"
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $r {
        db.get "user" {
          field_name = "id"
          field_value = $r.author_id
        } as $author
        db.get "membership" {
          field_name = "user_id"
          field_value = $r.author_id
        } as $author_m
        var $tier { value = "member" }
        conditional {
          if (`$author_m != null`) {
            var.update $tier { value = $author_m.trust_tier }
          }
        }
        var.update $items {
          value = $items|push:{
            review: $r,
            author: { id: $author.id, name: $author.name, trust_tier: $tier }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($rows|count) } }
  }
  response = $resp
  guid = "ptEyF_VFFwCLIXjCJQpbsKaKVgc"
}
