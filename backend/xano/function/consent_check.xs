function "consent_check" {
  description = "Assert the user's latest consent record for a purpose is granted (DPDP purpose limitation, ASM-013)."
  input {
    int user_id
    text purpose
  }
  stack {
    db.query "consent_record" {
      where = $db.consent_record.user_id == $input.user_id && $db.consent_record.purpose == $input.purpose
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    precondition (($rows|count) > 0) {
      error_type = "accessdenied"
      error = "Consent required for this action"
    }
    var $latest { value = ($rows|first) }
    precondition ($latest.status == "granted") {
      error_type = "accessdenied"
      error = "Consent for this purpose has been withdrawn"
    }
  }
  response = true
  guid = "z_fYctgr_P9NwdS9PMHQeNIIghQ"
}
