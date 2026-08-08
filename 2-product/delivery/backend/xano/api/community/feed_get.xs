query "feed" verb=GET {
  api_group = "community"
  auth = "user"
  description = "Fan-out-on-read feed (ASM-016): home locality (all scopes) + adjacent localities (scope nearby/city) + same-city localities (scope city), or a circle's posts. Merged + sorted + windowed in memory (FB-023-safe). Authors and viewer reactions enriched per window."
  input {
    int offset?=0
    int limit?=20
    text category?
    int circle_id?=0
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    var $merged { value = [] }
    conditional {
      if ($input.circle_id > 0) {
        db.query "circle_member" {
          where = $db.circle_member.circle_id == $input.circle_id && $db.circle_member.user_id == $u.id && $db.circle_member.status == "active"
          return = { type: "exists" }
        } as $in_circle
        precondition ($in_circle == true) {
          error_type = "accessdenied"
          error = "Join this circle to see its posts"
        }
        db.query "post" {
          where = $db.post.circle_id == $input.circle_id && $db.post.status == "active" && $db.post.category ==? $input.category
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $circle_posts
        var.update $merged { value = $circle_posts }
      }
      else {
        function.run "visible_locality_ids" {
          input = { user_id: $u.id }
        } as $vis
        db.query "post" {
          where = $db.post.locality_id == $vis.home_id && $db.post.circle_id == 0 && $db.post.status == "active" && $db.post.category ==? $input.category
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $home_posts
        var.update $merged { value = $merged|merge:$home_posts }
        foreach ($vis.adjacent_ids) {
          each as $adj_id {
            db.query "post" {
              where = $db.post.locality_id == $adj_id && $db.post.circle_id == 0 && $db.post.status == "active" && ($db.post.scope == "nearby" || $db.post.scope == "city") && $db.post.category ==? $input.category
              sort = { created_at: "desc" }
              return = { type: "list" }
            } as $adj_posts
            var.update $merged { value = $merged|merge:$adj_posts }
          }
        }
        foreach ($vis.city_ids) {
          each as $city_loc_id {
            conditional {
              if (`$city_loc_id != $vis.home_id && (($vis.adjacent_ids|some:$$ == $city_loc_id) == false)`) {
                db.query "post" {
                  where = $db.post.locality_id == $city_loc_id && $db.post.circle_id == 0 && $db.post.status == "active" && $db.post.scope == "city" && $db.post.category ==? $input.category
                  sort = { created_at: "desc" }
                  return = { type: "list" }
                } as $city_posts
                var.update $merged { value = $merged|merge:$city_posts }
              }
            }
          }
        }
      }
    }
    var $sorted { value = ($merged|sort:"created_at":"decimal":true) }
    var $window { value = ($sorted|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $p {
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
          if (`$author_m != null`) {
            var.update $author_tier { value = $author_m.trust_tier }
          }
        }
        db.query "reaction" {
          where = $db.reaction.user_id == $u.id && $db.reaction.target_kind == "post" && $db.reaction.target_id == $p.id
          return = { type: "single" }
        } as $my_reaction
        var.update $items {
          value = $items|push:{
            post: $p,
            author: {
              id: $author.id,
              name: $author.name,
              avatar: $author.avatar,
              trust_tier: $author_tier
            },
            my_reaction: $my_reaction
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($sorted|count), offset: $input.offset, limit: $input.limit } }
  }
  response = $resp
  guid = "Vva7qyyo3qkFe3C7xYL-iK3Y4d0"
}
