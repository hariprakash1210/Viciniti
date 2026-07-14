task "maintenance_hourly" {
  description = "Hourly maintenance (consolidated — instance task quota, ASM-045). Logic in sweep_hourly."
  stack {
    function.run "sweep_hourly" {
      input = {}
    } as $result
    debug.log { value = "maintenance_hourly: " ~ ($result|json_encode) }
  }
  schedule = [{starts_on: 2026-01-01 00:15:00+0000, freq: 3600}]
  guid = "CnQ9gnesidqq7A2N59s4DtNr1CY"
}
