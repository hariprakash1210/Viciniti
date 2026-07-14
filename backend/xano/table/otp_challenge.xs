table "otp_challenge" {
  auth = false
  schema {
    int id
    timestamp created_at?=now
    text phone filters=trim {
      sensitive = true
    }
    text code_hash {
      description = "sha256(phone ~ code ~ $env.OTP_PEPPER) — plaintext codes are never stored"
    }
    enum purpose?="login" {
      values = ["login"]
    }
    timestamp expires_at
    int attempts?=0
    timestamp consumed_at?
  }
  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "phone"}, {name: "created_at", op: "desc"}]}
  ]
  guid = "hCWLr_gRMzuMEEXKJM6Q8I9I6_M"
}
