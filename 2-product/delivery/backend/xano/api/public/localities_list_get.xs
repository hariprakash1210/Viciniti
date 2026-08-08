query "localities_list" verb=GET {
  api_group = "public"
  description = "List localities for onboarding (filter by city and/or pincode). Null-safe filters."
  input {
    text city? filters=trim
    text pincode? filters=trim
  }
  stack {
    db.query "locality" {
      where = $db.locality.city ==? $input.city && $db.locality.pincode ==? $input.pincode
      sort = { name: "asc" }
      return = { type: "list" }
    } as $rows
    var $resp { value = { items: $rows, total: ($rows|count) } }
  }
  response = $resp
  guid = "f71FOe5BrZGVoXv1iujX2Juhceg"
}
