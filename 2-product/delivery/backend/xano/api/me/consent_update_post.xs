query "consent_update" verb=POST {
  api_group = "me"
  auth = "user"
  description = "Grant or withdraw a consent purpose (append-only registry; withdrawal as easy as grant — DPDP). account_service cannot be withdrawn here — that path is account deletion."
  input {
    text purpose
    text action
    text language?="en"
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    precondition ($input.action == "grant" || $input.action == "withdraw") {
      error_type = "inputerror"
      error = "action must be grant or withdraw"
    }
    var $valid_purposes { value = ["community_content", "provider_directory", "marketing", "analytics"] }
    precondition (($valid_purposes|some:$$ == $input.purpose) == true) {
      error_type = "inputerror"
      error = "Unknown purpose, or account_service (withdraw it by deleting your account)"
    }
    function.run "config_get" {
      input = { key: "notice_version", fallback: "v1" }
    } as $notice
    var $status { value = "granted" }
    var $withdrawn_at { value = 0 }
    conditional {
      if ($input.action == "withdraw") {
        var.update $status { value = "withdrawn" }
        var.update $withdrawn_at { value = now }
      }
    }
    db.add "consent_record" {
      data = {
        user_id: $u.id,
        purpose: $input.purpose,
        notice_version: $notice,
        language: $input.language,
        status: $status,
        withdrawn_at: $withdrawn_at
      }
    } as $row
    function.run "audit_write" {
      input = { actor_id: $u.id, action: ("consent_" ~ $input.action), entity: "consent_record", entity_id: $row.id, meta: { purpose: $input.purpose } }
    } as $audit_id
    var $resp { value = { purpose: $input.purpose, status: $status } }
  }
  response = $resp
  guid = "y1QNu6OssKfJGe68p27nhzgTZTk"
}
