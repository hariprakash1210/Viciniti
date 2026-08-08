query "grievances_admin" verb=GET {
  api_group = "moderation"
  auth = "user"
  description = "Grievance register for the platform admin / grievance officer, open first, SLA deadlines visible."
  input {
    text status?
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.query "grievance" {
      where = $db.grievance.status ==? $input.status
      sort = { created_at: "asc" }
      return = { type: "list" }
    } as $rows
    var $resp { value = { items: $rows, total: ($rows|count) } }
  }
  response = $resp
  guid = "b1HfBLzzQkcLba81NGZO1IcsRDw"
}
