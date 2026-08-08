function "sweep_hourly" {
  description = "Hourly maintenance sweep (extracted from individual tasks — instance task quota, ASM-045): purge old OTP challenges + stale rate windows, expire alerts."
  input {
  }
  stack {
    var $cutoff { value = (now|transform_timestamp:"-24 hours") }
    db.query "otp_challenge" {
      where = $db.otp_challenge.created_at < $cutoff
      return = { type: "list" }
    } as $old_otps
    foreach ($old_otps) {
      each as $otp_row {
        db.del "otp_challenge" {
          field_name = "id"
          field_value = $otp_row.id
        }
      }
    }
    db.query "rate_limit" {
      where = $db.rate_limit.window_start > 0 && $db.rate_limit.window_start < $cutoff
      return = { type: "list" }
    } as $stale_windows
    foreach ($stale_windows) {
      each as $rl_row {
        db.del "rate_limit" {
          field_name = "id"
          field_value = $rl_row.id
        }
      }
    }
    var $now_ref { value = now }
    db.query "alert" {
      where = $db.alert.status == "active" && $db.alert.expires_at > 0 && $db.alert.expires_at < $now_ref
      return = { type: "list" }
    } as $due_alerts
    foreach ($due_alerts) {
      each as $alert_row {
        db.edit "alert" {
          field_name = "id"
          field_value = $alert_row.id
          data = { status: "expired" }
        }
      }
    }
    var $resp {
      value = {
        otps_purged: ($old_otps|count),
        windows_purged: ($stale_windows|count),
        alerts_expired: ($due_alerts|count)
      }
    }
  }
  response = $resp
  guid = "Gg3pZQt2beM1rcOJEDxfmNMQrPQ"
}
