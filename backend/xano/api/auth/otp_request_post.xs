query "otp_request" verb=POST {
  api_group = "auth"
  description = "Request a login OTP for a phone number. Rate-limited 3 per phone per 15 min (DB-table limiter). SMS dispatch is stubbed (ASM-020); DEV_OTP_ECHO=true returns dev_code for sandbox/testing."
  input {
    text phone filters=trim
  }
  stack {
    precondition (($input.phone|strlen) >= 10) {
      error_type = "inputerror"
      error = "Enter a valid phone number"
    }
    function.run "rate_check" {
      input = { key: ("otp:" ~ $input.phone), limit: 3, window_secs: 900 }
    } as $rc
    function.run "otp_issue" {
      input = { phone: $input.phone }
    } as $issued
  }
  response = $issued
  guid = "tjbO2zy99pyY-hhUnP45AoqhmdQ"
}
