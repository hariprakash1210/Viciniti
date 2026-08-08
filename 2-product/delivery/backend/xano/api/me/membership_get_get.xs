query "membership_get" verb=GET {
  api_group = "me"
  auth = "user"
  description = "Current home membership + locality + vouch progress toward the next tier."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    db.get "locality" {
      field_name = "id"
      field_value = $m.locality_id
    } as $loc
    db.query "vouch" {
      where = $db.vouch.vouchee_id == $u.id && $db.vouch.locality_id == $m.locality_id
      return = { type: "count" }
    } as $vouch_count
    function.run "config_get" {
      input = { key: "vouch_threshold", fallback: 3 }
    } as $threshold
    var $resp {
      value = {
        membership: $m,
        locality: $loc,
        vouches_received: $vouch_count,
        vouch_threshold: $threshold
      }
    }
  }
  response = $resp
  guid = "gycUxLxzbKykLAxqgSV4J4traKw"
}
