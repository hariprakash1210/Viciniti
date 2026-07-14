query "verifications_queue" verb=GET {
  api_group = "admin"
  auth = "user"
  description = "Pending verification requests (residency + provider identity) with requester context."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.query "verification_request" {
      where = $db.verification_request.status == "pending"
      sort = { created_at: "asc" }
      return = { type: "list" }
    } as $rows
    var $items { value = [] }
    foreach ($rows) {
      each as $req {
        db.get "user" {
          field_name = "id"
          field_value = $req.user_id
        } as $requester
        var.update $items {
          value = $items|push:{
            request: $req,
            requester: { id: $requester.id, name: $requester.name, phone: $requester.phone }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($items|count) } }
  }
  response = $resp
  guid = "AKftlTqmp68Kz-Go43GWmJQsQDY"
}
