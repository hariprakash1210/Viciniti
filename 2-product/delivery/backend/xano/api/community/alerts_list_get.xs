query "alerts_list" verb=GET {
  api_group = "community"
  auth = "user"
  description = "Active, unexpired alerts for the home locality + adjacent localities, newest first (expiry cutoff precomputed — FB-024)."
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
    db.query "alert" {
      where = $db.alert.locality_id == $vis.home_id && $db.alert.status == "active"
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $home_alerts
    var.update $merged { value = $merged|merge:$home_alerts }
    foreach ($vis.adjacent_ids) {
      each as $adj_id {
        db.query "alert" {
          where = $db.alert.locality_id == $adj_id && $db.alert.status == "active"
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $adj_alerts
        var.update $merged { value = $merged|merge:$adj_alerts }
      }
    }
    var $now_ms { value = (now|to_ms) }
    var $fresh { value = ($merged|filter:($$.expires_at == 0 || ($$.expires_at|to_ms) > $now_ms)) }
    var $sorted { value = ($fresh|sort:"created_at":"decimal":true) }
    var $resp { value = { items: $sorted, total: ($sorted|count) } }
  }
  response = $resp
  guid = "LB3Ei8PrBQ6vcapbgnk8nCCHld0"
}
