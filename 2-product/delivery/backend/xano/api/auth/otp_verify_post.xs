query "otp_verify" verb=POST {
  api_group = "auth"
  description = "Verify an OTP and issue an auth token. First login requires name + age_confirmed=true (18+ gate, ASM-012) and records the core-service consent purposes (ASM-013). Marketing/analytics consents are NEVER auto-granted."
  input {
    text phone filters=trim
    text code filters=trim
    text name? filters=trim
    bool age_confirmed?=false
    text language?="en"
  }
  stack {
    function.run "rate_check" {
      input = { key: ("otpv:" ~ $input.phone), limit: 10, window_secs: 900 }
    } as $rc
    function.run "otp_check" {
      input = { phone: $input.phone, code: $input.code }
    } as $checked
    db.get "user" {
      field_name = "phone"
      field_value = $input.phone
    } as $u
    var $is_new { value = false }
    conditional {
      if ($u == null) {
        precondition ($input.name != null && (($input.name|strlen) >= 2)) {
          error_type = "inputerror"
          error = "Name is required to create your account"
        }
        precondition ($input.age_confirmed == true) {
          error_type = "inputerror"
          error = "You must confirm you are 18 or older to use Viciniti"
        }
        function.run "config_get" {
          input = { key: "notice_version", fallback: "v1" }
        } as $notice
        db.transaction {
          stack {
            db.add "user" {
              data = {
                phone: $input.phone,
                name: $input.name,
                language: $input.language,
                status: "active",
                is_platform_admin: false,
                age_confirmed: true,
                last_login_at: now,
                deleted_at: 0,
                anonymized: false
              }
            } as $created
            var $core_purposes { value = ["account_service", "community_content", "provider_directory"] }
            foreach ($core_purposes) {
              each as $purpose {
                db.add "consent_record" {
                  data = {
                    user_id: $created.id,
                    purpose: $purpose,
                    notice_version: $notice,
                    language: $input.language,
                    status: "granted",
                    withdrawn_at: 0
                  }
                }
              }
            }
          }
        }
        var.update $u { value = $created }
        var.update $is_new { value = true }
      }
      else {
        precondition ($u.status == "active") {
          error_type = "accessdenied"
          error = "This account is suspended or deleted"
        }
        db.edit "user" {
          field_name = "id"
          field_value = $u.id
          data = { last_login_at: now }
        }
      }
    }
    security.create_auth_token {
      table = "user"
      id = $u.id
      extras = {}
      expiration = 2592000
    } as $token
    var $resp {
      value = {
        token: $token,
        is_new: $is_new,
        user: {
          id: $u.id,
          name: $u.name,
          phone: $u.phone,
          language: $u.language
        }
      }
    }
  }
  response = $resp
  guid = "Pb-4icxU22dVPuDe0ip1m62TO54"
}
