query "my_listings" verb=GET {
  api_group = "market"
  auth = "user"
  description = "Caller's own listings across all statuses, newest first."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "listing" {
      where = $db.listing.seller_id == $u.id && $db.listing.status != "deleted"
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    var $resp { value = { items: $rows, total: ($rows|count) } }
  }
  response = $resp
  guid = "h8yKTNUhYKumsXgjDljKdy1lIMM"
}
