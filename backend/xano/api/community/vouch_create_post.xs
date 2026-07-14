query "vouch_create" verb=POST {
  api_group = "community"
  auth = "user"
  description = "Vouch for a neighbour in your locality (voucher must be vouched+ — trust flows downward, ASM-010; first vouched users come via admin residency confirmation). At the config threshold (default 3) the vouchee is promoted member→vouched. Logic lives in the vouch_apply function."
  input {
    int vouchee_user_id
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "vouch_apply" {
      input = { voucher_id: $u.id, vouchee_id: $input.vouchee_user_id }
    } as $result
    var $resp { value = $result }
  }
  response = $resp
  guid = "kHvePCgmyNitsYW_X19JisSNn38"
}
