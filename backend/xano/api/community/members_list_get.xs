query "members_list" verb=GET {
  api_group = "community"
  auth = "user"
  description = "Locality member directory — privacy-minimal by design (ASM-033): name, trust badge, role only. Never phone, flat, or email."
  input {
    int offset?=0
    int limit?=50
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_membership" {
      input = { user_id: $u.id }
    } as $m
    db.query "membership" {
      where = $db.membership.locality_id == $m.locality_id && $db.membership.status == "active"
      sort = { created_at: "asc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $mem {
        db.get "user" {
          field_name = "id"
          field_value = $mem.user_id
        } as $member_user
        conditional {
          if (`$member_user != null && $member_user.status == "active"`) {
            var.update $items {
              value = $items|push:{
                user_id: $mem.user_id,
                name: $member_user.name,
                avatar: $member_user.avatar,
                trust_tier: $mem.trust_tier,
                role: $mem.role,
                joined_at: $mem.created_at
              }
            }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($rows|count) } }
  }
  response = $resp
  guid = "wM6g6b0va60TzbIAYLxJ3LJ35Bg"
}
