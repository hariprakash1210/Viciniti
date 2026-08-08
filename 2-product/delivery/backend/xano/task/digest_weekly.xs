task "digest_weekly" {
  description = "Weekly digest compiler (logic in digest_compile)."
  stack {
    function.run "digest_compile" {
      input = { mode: "weekly" }
    } as $result
    debug.log { value = "digest_weekly sent: " ~ (($result|get:"digests_sent":0)|to_text) }
  }
  schedule = [{starts_on: 2026-01-04 03:00:00+0000, freq: 604800}]
  guid = "qVPZGZaaBSELDLfzOY6SjHr5KTE"
}
