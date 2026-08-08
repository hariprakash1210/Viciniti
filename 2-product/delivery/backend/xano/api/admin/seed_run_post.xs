query "seed_run" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Run the idempotent reference-data seeder (categories + config defaults)."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    function.run "seed_reference_data" {
      input = {}
    } as $seeded
    var $resp { value = $seeded }
  }
  response = $resp
  guid = "aqB_KjaS1-F-WEtY2jmntB5kY9s"
}
