query "enquiries_my" verb=GET {
  api_group = "providers"
  auth = "user"
  description = "Caller's enquiries as customer (sent) or provider (received), counterpart enriched, newest first."
  input {
    text role?="customer"
    int offset?=0
    int limit?=20
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    var $rows { value = [] }
    conditional {
      if ($input.role == "provider") {
        function.run "require_provider" {
          input = { user_id: $u.id }
        } as $p
        db.query "enquiry" {
          where = $db.enquiry.provider_id == $p.id
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $received
        var.update $rows { value = $received }
      }
      else {
        db.query "enquiry" {
          where = $db.enquiry.customer_id == $u.id
          sort = { created_at: "desc" }
          return = { type: "list" }
        } as $sent
        var.update $rows { value = $sent }
      }
    }
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $e {
        var $counterpart { value = null }
        conditional {
          if ($input.role == "provider") {
            db.get "user" {
              field_name = "id"
              field_value = $e.customer_id
            } as $cust
            var.update $counterpart { value = { id: $cust.id, name: $cust.name } }
          }
          else {
            db.get "provider_profile" {
              field_name = "id"
              field_value = $e.provider_id
            } as $prov
            conditional {
              if (`$prov != null`) {
                var.update $counterpart { value = { id: $prov.id, name: $prov.display_name } }
              }
            }
          }
        }
        var.update $items {
          value = $items|push:{ enquiry: $e, counterpart: $counterpart }
        }
      }
    }
    var $resp { value = { items: $items, total: ($rows|count) } }
  }
  response = $resp
  guid = "4kiGpRM3_z0sicjpSx1B_W2TYfs"
}
