query "listings_browse" verb=GET {
  api_group = "market"
  auth = "user"
  description = "Browse active listings across home + adjacent (scope nearby/city) + same-city (scope city) localities; optional category filter and in-memory text search (q); windowed."
  input {
    text category?
    text q?
    int offset?=0
    int limit?=20
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "visible_locality_ids" {
      input = { user_id: $u.id }
    } as $vis
    var $merged { value = [] }
    db.query "listing" {
      where = $db.listing.locality_id == $vis.home_id && $db.listing.status == "active" && $db.listing.category ==? $input.category
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $home_rows
    var.update $merged { value = $merged|merge:$home_rows }
    foreach ($vis.adjacent_ids) {
      each as $adj_id {
        db.query "listing" {
          where = $db.listing.locality_id == $adj_id && $db.listing.status == "active" && ($db.listing.scope == "nearby" || $db.listing.scope == "city") && $db.listing.category ==? $input.category
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $adj_rows
        var.update $merged { value = $merged|merge:$adj_rows }
      }
    }
    foreach ($vis.city_ids) {
      each as $city_loc_id {
        conditional {
          if (`$city_loc_id != $vis.home_id && (($vis.adjacent_ids|some:$$ == $city_loc_id) == false)`) {
            db.query "listing" {
              where = $db.listing.locality_id == $city_loc_id && $db.listing.status == "active" && $db.listing.scope == "city" && $db.listing.category ==? $input.category
              sort = { created_at: "desc" }
              return = { type: "list" }
            } as $city_rows
            var.update $merged { value = $merged|merge:$city_rows }
          }
        }
      }
    }
    var $filtered { value = $merged }
    conditional {
      if ($input.q != null && (($input.q|strlen) > 0)) {
        var $matched { value = [] }
        foreach ($merged) {
          each as $lst {
            text.icontains $lst.title {
              value = $input.q
            } as $in_title
            text.icontains $lst.description {
              value = $input.q
            } as $in_desc
            conditional {
              if (`$in_title == true || $in_desc == true`) {
                var.update $matched { value = $matched|push:$lst }
              }
            }
          }
        }
        var.update $filtered { value = $matched }
      }
    }
    var $sorted { value = ($filtered|sort:"created_at":"decimal":true) }
    var $window { value = ($sorted|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $lst {
        db.get "user" {
          field_name = "id"
          field_value = $lst.seller_id
        } as $seller
        var.update $items {
          value = $items|push:{
            listing: $lst,
            seller: { id: $seller.id, name: $seller.name, avatar: $seller.avatar }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($sorted|count), offset: $input.offset, limit: $input.limit } }
  }
  response = $resp
  guid = "iQ7g751y_bRKSsRa6M0VbsmKRLI"
}
