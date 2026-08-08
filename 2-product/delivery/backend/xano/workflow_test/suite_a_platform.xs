workflow_test "suite_a_platform" {
  stack {
    function.call "seed_reference_data" {
      input = {}
    } as $seeded
    expect.to_be_defined ($seeded)
    expect.to_equal ($seeded.categories) { value = 20 }
    expect.to_equal ($seeded.configs) { value = 11 }
    function.call "config_get" {
      input = { key: "otp_ttl_secs", fallback: 0 }
    } as $ttl
    expect.to_equal ($ttl) { value = 300 }
    function.call "config_get" {
      input = { key: "nonexistent_key_x", fallback: 42 }
    } as $fb
    expect.to_equal ($fb) { value = 42 }
    function.call "otp_issue" {
      input = { phone: "9990000001" }
    } as $issued
    expect.to_be_defined ($issued)
    expect.to_be_true ($issued.sent)
    expect.to_not_equal ($issued.dev_code) { value = "" }
    expect.to_throw {
      stack {
        function.call "otp_check" {
          input = { phone: "9990000001", code: "badcode" }
        } as $bad
      }
      exception = "Invalid code"
    }
    function.call "otp_issue" {
      input = { phone: "9990000001" }
    } as $issued2
    function.call "otp_check" {
      input = { phone: "9990000001", code: $issued2.dev_code }
    } as $checked
    expect.to_be_defined ($checked)
    expect.to_be_true ($checked.valid)
    expect.to_throw {
      stack {
        function.call "rate_check" {
          input = { key: "rl_test_fixed", limit: 3, window_secs: 60 }
        } as $c1
        function.call "rate_check" {
          input = { key: "rl_test_fixed", limit: 3, window_secs: 60 }
        } as $c2
        function.call "rate_check" {
          input = { key: "rl_test_fixed", limit: 3, window_secs: 60 }
        } as $c3
        function.call "rate_check" {
          input = { key: "rl_test_fixed", limit: 3, window_secs: 60 }
        } as $c4
      }
      exception = "Too many requests"
    }
  }
  tags = ["platform", "seed", "otp", "rate-limit"]
  guid = "dMhehtemqwnxECEdcNC7CyYl2Kw"
}
