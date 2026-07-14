function "require_tier" {
  description = "Assert the user's trust tier meets the minimum (member < vouched < resident_verified). Returns the membership."
  input {
    int user_id
    text min_tier
  }
  stack {
    function.run "require_membership" {
      input = { user_id: $input.user_id }
    } as $m
    var $need { value = 1 }
    switch ($input.min_tier) {
      case ("vouched") {
        var.update $need { value = 2 }
      } break
      case ("resident_verified") {
        var.update $need { value = 3 }
      } break
      default {
        var.update $need { value = 1 }
      }
    }
    var $have { value = 1 }
    switch ($m.trust_tier) {
      case ("vouched") {
        var.update $have { value = 2 }
      } break
      case ("resident_verified") {
        var.update $have { value = 3 }
      } break
      default {
        var.update $have { value = 1 }
      }
    }
    precondition ($have >= $need) {
      error_type = "accessdenied"
      error = "This action needs a higher trust level. Get vouched by verified neighbours or complete residency verification."
    }
  }
  response = $m
  guid = "P3siop4NwwMlnKVzSBLaiHyzLpk"
}
