query "provider_get" verb=GET {
  api_group = "providers"
  auth = "user"
  description = "Full provider profile: categories, service areas, recent reviews, subscription badge state."
  input {
    int provider_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "provider_profile" {
      field_name = "id"
      field_value = $input.provider_id
    } as $p
    precondition ($p != null && $p.status != "suspended") {
      error_type = "notfound"
      error = "Provider not found"
    }
    db.query "provider_category_map" {
      where = $db.provider_category_map.provider_id == $p.id
      return = { type: "list" }
    } as $cat_maps
    var $categories { value = [] }
    foreach ($cat_maps) {
      each as $cm {
        db.get "provider_category" {
          field_name = "id"
          field_value = $cm.category_id
        } as $cat
        conditional {
          if (`$cat != null`) {
            var.update $categories { value = $categories|push:{ id: $cat.id, name: $cat.name, name_hi: $cat.name_hi, slug: $cat.slug } }
          }
        }
      }
    }
    db.query "provider_area" {
      where = $db.provider_area.provider_id == $p.id
      return = { type: "list" }
    } as $area_rows
    var $areas { value = [] }
    foreach ($area_rows) {
      each as $ar {
        db.get "locality" {
          field_name = "id"
          field_value = $ar.locality_id
        } as $loc
        conditional {
          if (`$loc != null`) {
            var.update $areas { value = $areas|push:{ id: $loc.id, name: $loc.name, city: $loc.city } }
          }
        }
      }
    }
    db.query "review" {
      where = $db.review.provider_id == $p.id && $db.review.status == "active"
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $reviews
    var $recent { value = ($reviews|slice:0:3) }
    var $recent_reviews { value = [] }
    foreach ($recent) {
      each as $r {
        db.get "user" {
          field_name = "id"
          field_value = $r.author_id
        } as $author
        var.update $recent_reviews {
          value = $recent_reviews|push:{
            review: $r,
            author: { id: $author.id, name: $author.name }
          }
        }
      }
    }
    var $resp {
      value = {
        provider: {
          id: $p.id,
          display_name: $p.display_name,
          bio: $p.bio,
          years_experience: $p.years_experience,
          verification_status: $p.verification_status,
          whatsapp_available: $p.whatsapp_available,
          status: $p.status,
          avg_rating: $p.avg_rating,
          review_count: $p.review_count,
          subscription_status: $p.subscription_status
        },
        categories: $categories,
        areas: $areas,
        recent_reviews: $recent_reviews,
        total_reviews: ($reviews|count)
      }
    }
  }
  response = $resp
  guid = "SclR6A77p-ZdlbQFUj1Hqu3dqw4"
}
