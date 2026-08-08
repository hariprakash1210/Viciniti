function "rate_check" {
  description = "DB-table rate limiter (Essential-plan fallback for redis.ratelimit, ASM-003). Throws 400 when the key exceeds limit within window_secs."
  input {
    text key
    int limit
    int window_secs
  }
  stack {
    db.get "rate_limit" {
      field_name = "key"
      field_value = $input.key
    } as $rl
    conditional {
      if ($rl == null) {
        db.add "rate_limit" {
          data = { key: $input.key, window_start: now, count: 1 }
        } as $created
      }
      else {
        var $window_ms { value = $input.window_secs * 1000 }
        var $expired { value = (($rl.window_start|to_ms) + $window_ms) < (now|to_ms) }
        conditional {
          if ($expired == true) {
            db.edit "rate_limit" {
              field_name = "id"
              field_value = $rl.id
              data = { window_start: now, count: 1 }
            }
          }
          else {
            precondition ($rl.count < $input.limit) {
              error_type = "inputerror"
              error = "Too many requests. Please wait and try again."
            }
            db.edit "rate_limit" {
              field_name = "id"
              field_value = $rl.id
              data = { count: $rl.count + 1 }
            }
          }
        }
      }
    }
    var $ok { value = true }
  }
  response = $ok
  guid = "EEOe8Nn49oNVJionwIC3pYH7nYs"
}
