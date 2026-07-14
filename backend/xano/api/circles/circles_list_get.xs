query "circles_list" verb=GET {
  api_group = "circles"
  auth = "user"
  description = "Circles visible to the caller: home-locality circles (all scopes), adjacent-locality circles scoped nearby/city, same-city circles scoped city. Caller's membership status attached."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "visible_locality_ids" {
      input = { user_id: $u.id }
    } as $vis
    var $merged { value = [] }
    db.query "circle" {
      where = $db.circle.locality_id == $vis.home_id && $db.circle.status == "active"
      return = { type: "list" }
    } as $home_circles
    var.update $merged { value = $merged|merge:$home_circles }
    foreach ($vis.adjacent_ids) {
      each as $adj_id {
        db.query "circle" {
          where = $db.circle.locality_id == $adj_id && $db.circle.status == "active" && ($db.circle.scope == "nearby" || $db.circle.scope == "city")
          return = { type: "list" }
        } as $adj_circles
        var.update $merged { value = $merged|merge:$adj_circles }
      }
    }
    foreach ($vis.city_ids) {
      each as $city_loc_id {
        conditional {
          if (`$city_loc_id != $vis.home_id && (($vis.adjacent_ids|some:$$ == $city_loc_id) == false)`) {
            db.query "circle" {
              where = $db.circle.locality_id == $city_loc_id && $db.circle.status == "active" && $db.circle.scope == "city"
              return = { type: "list" }
            } as $city_circles
            var.update $merged { value = $merged|merge:$city_circles }
          }
        }
      }
    }
    var $items { value = [] }
    foreach ($merged) {
      each as $c {
        db.query "circle_member" {
          where = $db.circle_member.circle_id == $c.id && $db.circle_member.user_id == $u.id
          return = { type: "single" }
        } as $my_cm
        var $my_status { value = "" }
        conditional {
          if (`$my_cm != null`) {
            var.update $my_status { value = $my_cm.status }
          }
        }
        var.update $items {
          value = $items|push:{ circle: $c, my_status: $my_status }
        }
      }
    }
    var $resp { value = { items: $items, total: ($items|count) } }
  }
  response = $resp
  guid = "8t10XeqZY6i_uZbQc2yUB81_-mk"
}
