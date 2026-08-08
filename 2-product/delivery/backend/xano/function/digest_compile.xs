function "digest_compile" {
  description = "Bundle unread, undigested notifications for users whose per-category pref is daily/weekly into one summary notification each. Email dispatch stubbed (ASM-023) — the summary is in-app; the digest itself is marked digest_included to avoid re-bundling."
  input {
    text mode
  }
  stack {
    precondition ($input.mode == "daily" || $input.mode == "weekly") {
      error_type = "inputerror"
      error = "mode must be daily or weekly"
    }
    db.query "notification_pref" {
      where = $db.notification_pref.mode == $input.mode
      return = { type: "list" }
    } as $prefs
    var $per_user { value = {} }
    foreach ($prefs) {
      each as $pref {
        db.query "notification" {
          where = $db.notification.user_id == $pref.user_id && $db.notification.category == $pref.category && $db.notification.read_at == 0 && $db.notification.digest_included == false
          return = { type: "list" }
        } as $rows
        conditional {
          if (`($rows|count) > 0`) {
            foreach ($rows) {
              each as $n {
                db.edit "notification" {
                  field_name = "id"
                  field_value = $n.id
                  data = { digest_included: true }
                }
              }
            }
            var $key { value = ($pref.user_id|to_text) }
            var $prev { value = ($per_user|get:$key:0) }
            var.update $per_user { value = $per_user|set:$key:($prev + ($rows|count)) }
          }
        }
      }
    }
    var $digests_sent { value = 0 }
    foreach ($per_user|entries) {
      each as $entry {
        db.add "notification" {
          data = {
            user_id: ($entry.key|to_int),
            category: "system",
            title: "Your " ~ $input.mode ~ " neighbourhood digest: " ~ ($entry.value|to_text) ~ " updates",
            body: "Open Viciniti to catch up on what happened around you.",
            ref: null,
            read_at: 0,
            digest_included: true
          }
        } as $digest_n
        debug.log { value = "Email dispatch stub: digest for user " ~ $entry.key }
        var.update $digests_sent { value = $digests_sent + 1 }
      }
    }
    var $resp { value = { mode: $input.mode, digests_sent: $digests_sent } }
  }
  response = $resp
  guid = "TCOMQ93nSBNyyII_wzArGhk_HnQ"
}
