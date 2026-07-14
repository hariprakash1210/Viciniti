task "maintenance_daily" {
  description = "Daily maintenance + daily digest (consolidated — instance task quota, ASM-045). Logic in sweep_daily + digest_compile."
  stack {
    function.run "sweep_daily" {
      input = {}
    } as $sweep
    function.run "digest_compile" {
      input = { mode: "daily" }
    } as $digest
    debug.log { value = "maintenance_daily: " ~ ($sweep|json_encode) ~ " digests: " ~ (($digest|get:"digests_sent":0)|to_text) }
  }
  schedule = [{starts_on: 2026-01-01 21:00:00+0000, freq: 86400}]
  guid = "g6IQ7XrzqkkAyB1fa73NW2MsZkE"
}
