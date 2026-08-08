function "otp_check" {
  description = "Validate an OTP for a phone: latest unconsumed challenge, TTL + attempt caps, salted-hash compare, consume on success."
  input {
    text phone
    text code
  }
  stack {
    function.run "config_get" {
      input = { key: "otp_max_attempts", fallback: 5 }
    } as $max_attempts
    db.query "otp_challenge" {
      where = $db.otp_challenge.phone == $input.phone && $db.otp_challenge.consumed_at == 0
      sort = { created_at: "desc" }
      return = { type: "list" }
    } as $rows
    precondition (($rows|count) > 0) {
      error_type = "inputerror"
      error = "Request an OTP first"
    }
    var $ch { value = ($rows|first) }
    precondition (($ch.expires_at|to_ms) > (now|to_ms)) {
      error_type = "inputerror"
      error = "OTP expired. Request a new one."
    }
    precondition ($ch.attempts < $max_attempts) {
      error_type = "inputerror"
      error = "Too many attempts. Request a new OTP."
    }
    function.run "config_get" {
      input = { key: "otp_pepper", fallback: "" }
    } as $pepper
    var $expect { value = (($input.phone ~ $input.code ~ $pepper)|sha256) }
    var $ok { value = ($expect == $ch.code_hash) }
    conditional {
      if ($ok == false) {
        db.edit "otp_challenge" {
          field_name = "id"
          field_value = $ch.id
          data = { attempts: $ch.attempts + 1 }
        }
      }
    }
    precondition ($ok == true) {
      error_type = "inputerror"
      error = "Invalid code"
    }
    db.edit "otp_challenge" {
      field_name = "id"
      field_value = $ch.id
      data = { consumed_at: now }
    }
    var $resp { value = { valid: true } }
  }
  response = $resp
  guid = "e9q2UzIAjFEE5q7dE8Mnr2h65bI"
}
