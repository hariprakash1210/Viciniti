query "categories_list" verb=GET {
  api_group = "public"
  description = "Active provider categories (seeded set of ~20 Indian home services), with Hindi labels."
  input {
  }
  stack {
    db.query "provider_category" {
      where = $db.provider_category.status == "active"
      sort = { sort: "asc" }
      return = { type: "list" }
    } as $rows
    var $resp { value = { items: $rows, total: ($rows|count) } }
  }
  response = $resp
  guid = "P30ybsreJ01m5PYZ8Q1uYlaYXM4"
}
