function "notify" {
  description = "Insert an in-app notification honoring the user's per-category preference (ASM-024 defaults: message/enquiry/alert/moderation/system/comment_reply/event/review immediate; reaction/post_activity daily). mode=off skips entirely; digest modes are compiled by the digest tasks."
  input {
    int user_id
    text category
    text title
    text body?
    json ref?
  }
  stack {
    db.query "notification_pref" {
      where = $db.notification_pref.user_id == $input.user_id && $db.notification_pref.category == $input.category
      return = { type: "single" }
    } as $pref
    var $mode { value = "immediate" }
    conditional {
      if ($pref != null) {
        var.update $mode { value = $pref.mode }
      }
      else {
        switch ($input.category) {
          case ("reaction") {
            var.update $mode { value = "daily" }
          } break
          case ("post_activity") {
            var.update $mode { value = "daily" }
          } break
          default {
            var.update $mode { value = "immediate" }
          }
        }
      }
    }
    var $created_id { value = 0 }
    conditional {
      if ($mode != "off") {
        db.add "notification" {
          data = {
            user_id: $input.user_id,
            category: $input.category,
            title: $input.title,
            body: $input.body,
            ref: $input.ref,
            read_at: 0,
            digest_included: false
          }
        } as $n
        var.update $created_id { value = $n.id }
      }
    }
  }
  response = $created_id
  guid = "mtYAL8twZB1fU8FhZUp2ww8z3mU"
}
