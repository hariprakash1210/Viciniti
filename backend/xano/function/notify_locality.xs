function "notify_locality" {
  description = "Fan a notification out to every active member of a locality (used by critical alerts; bounded at pilot scale — revisit for async at growth)."
  input {
    int locality_id
    text category
    text title
    text body?
    json ref?
  }
  stack {
    db.query "membership" {
      where = $db.membership.locality_id == $input.locality_id && $db.membership.status == "active"
      return = { type: "list" }
    } as $members
    var $sent { value = 0 }
    foreach ($members) {
      each as $mem {
        function.run "notify" {
          input = {
            user_id: $mem.user_id,
            category: $input.category,
            title: $input.title,
            body: $input.body,
            ref: $input.ref
          }
        } as $nid
        var.update $sent { value = $sent + 1 }
      }
    }
  }
  response = $sent
  guid = "6YqCcBGmiwULj9_3iGOy3ttsRQA"
}
