function "visible_locality_ids" {
  description = "Resolve the geography a user can see: home locality, adjacent locality ids, and same-city locality ids (the feed/browse scope resolver, DESIGN ASM-016)."
  input {
    int user_id
  }
  stack {
    function.run "require_membership" {
      input = { user_id: $input.user_id }
    } as $m
    db.get "locality" {
      field_name = "id"
      field_value = $m.locality_id
    } as $home
    db.query "locality_adjacency" {
      where = $db.locality_adjacency.locality_id == $m.locality_id
      return = { type: "list" }
    } as $adj_rows
    var $adjacent_ids { value = ($adj_rows|map:$$.adjacent_id) }
    db.query "locality" {
      where = $db.locality.city == $home.city
      return = { type: "list" }
    } as $city_rows
    var $city_ids { value = ($city_rows|map:$$.id) }
    var $resp {
      value = {
        home_id: $m.locality_id,
        adjacent_ids: $adjacent_ids,
        city_ids: $city_ids
      }
    }
  }
  response = $resp
  guid = "6Kiaz9neTPZGGBo9-OfsfU4nqQI"
}
