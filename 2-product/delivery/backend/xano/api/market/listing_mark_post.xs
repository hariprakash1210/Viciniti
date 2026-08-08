query "listing_mark" verb=POST {
  api_group = "market"
  auth = "user"
  description = "Seller marks a listing active / reserved / sold (sold stamps sold_at)."
  input {
    int listing_id
    text status
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "listing" {
      field_name = "id"
      field_value = $input.listing_id
    } as $lst
    precondition ($lst != null && $lst.seller_id == $u.id) {
      error_type = "notfound"
      error = "Listing not found"
    }
    var $valid_status { value = ["active", "reserved", "sold"] }
    precondition (($valid_status|some:$$ == $input.status) == true) {
      error_type = "inputerror"
      error = "Invalid status"
    }
    var $sold_at { value = $lst.sold_at }
    conditional {
      if ($input.status == "sold") {
        var.update $sold_at { value = now }
      }
    }
    db.edit "listing" {
      field_name = "id"
      field_value = $lst.id
      data = { status: $input.status, sold_at: $sold_at }
    } as $updated
    var $resp { value = $updated }
  }
  response = $resp
  guid = "A-7Pr4O15RDUkWZSAPsU1P5YmAw"
}
