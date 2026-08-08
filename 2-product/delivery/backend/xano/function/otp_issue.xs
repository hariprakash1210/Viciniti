function "otp_issue" {
  description = "Generate a 6-digit OTP for a phone, store only its salted hash (never plaintext), and dispatch via the SMS stub (ASM-020: no SMS vendor yet). Pepper + dev-echo come from app_config (ASM-046) — SET dev_otp_echo=false BEFORE real users; env-var override is the launch upgrade path."
  input {
    text phone
  }
  stack {
    function.run "config_get" {
      input = { key: "otp_ttl_secs", fallback: 300 }
    } as $ttl
    function.run "config_get" {
      input = { key: "otp_pepper", fallback: "" }
    } as $pepper
    precondition ($pepper != "") {
      error_type = "standard"
      error = "OTP pepper not seeded — run seed_reference_data"
    }
    security.create_uuid as $seed
    var $hex { value = (($seed ~ (now|to_text))|sha256) }
    var $digits { value = (("/[^0-9]/"|regex_replace:"":$hex) ~ "000000") }
    var $code { value = ($digits|substr:0:6) }
    var $hash { value = (($input.phone ~ $code ~ $pepper)|sha256) }
    db.add "otp_challenge" {
      data = {
        phone: $input.phone,
        code_hash: $hash,
        purpose: "login",
        expires_at: (now|add_secs_to_timestamp:$ttl),
        attempts: 0,
        consumed_at: 0
      }
    } as $challenge
    debug.log { value = "SMS dispatch stub: OTP issued for " ~ $input.phone }
    function.run "config_get" {
      input = { key: "dev_otp_echo", fallback: false }
    } as $echo_enabled
    var $dev_code { value = "" }
    conditional {
      if ($echo_enabled == true) {
        var.update $dev_code { value = $code }
      }
    }
    var $resp { value = { sent: true, dev_code: $dev_code } }
  }
  response = $resp
  guid = "QRl80oLnvAfroxmIcPb3q0Yq3dc"
}
