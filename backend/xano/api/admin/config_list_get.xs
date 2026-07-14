query "config_list" verb=GET {
  api_group = "admin"
  auth = "user"
  description = "All app_config rows."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.query "app_config" {
      sort = { key: "asc" }
      return = { type: "list" }
    } as $rows
    var $resp { value = { items: $rows } }
  }
  response = $resp
  guid = "x6PTRy6cE2ILCcCbFfH-HPzxplk"
}
