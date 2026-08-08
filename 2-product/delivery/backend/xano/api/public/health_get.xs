query "health" verb=GET {
  api_group = "public"
  description = "Liveness check."
  input {
  }
  stack {
    var $ts { value = now }
    var $resp { value = { status: "ok", time: $ts } }
  }
  response = $resp
  guid = "LJiloRa-950GoVT4hilHmIabMys"
}
