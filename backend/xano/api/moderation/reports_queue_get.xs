query "reports_queue" verb=GET {
  api_group = "moderation"
  auth = "user"
  description = "Open reports for moderators (v1: all localities visible to any moderator — pilot scale, locality-scoped queues at v2 per ASM-025). Newest first."
  input {
    int offset?=0
    int limit?=30
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_moderator" {
      input = { user_id: $u.id }
    } as $mod
    db.query "report" {
      where = $db.report.status == "new" || $db.report.status == "under_review"
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $r {
        db.get "user" {
          field_name = "id"
          field_value = $r.reporter_id
        } as $reporter
        var.update $items {
          value = $items|push:{
            report: $r,
            reporter: { id: $reporter.id, name: $reporter.name }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($rows|count) } }
  }
  response = $resp
  guid = "hlK84XwK8uwwmS-x4mNckWEcCtI"
}
