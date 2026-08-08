query "consents_get" verb=GET {
  api_group = "me"
  auth = "user"
  description = "Latest consent state per purpose (DPDP access right; registry is append-only, newest row wins)."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.query "consent_record" {
      where = $db.consent_record.user_id == $u.id
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    var $seen { value = {} }
    var $latest { value = [] }
    foreach ($rows) {
      each as $row {
        conditional {
          if (`($seen|has:$row.purpose) == false`) {
            var.update $seen { value = $seen|set:$row.purpose:true }
            var.update $latest {
              value = $latest|push:{
                purpose: $row.purpose,
                status: $row.status,
                notice_version: $row.notice_version,
                language: $row.language,
                recorded_at: $row.created_at
              }
            }
          }
        }
      }
    }
    var $resp { value = { items: $latest } }
  }
  response = $resp
  guid = "acVjRsZuZWrXEvqmkoLIIEDQKxo"
}
