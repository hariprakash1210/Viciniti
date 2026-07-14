query "comments_list" verb=GET {
  api_group = "community"
  auth = "user"
  description = "Comments on a visible post, oldest first, windowed in memory; authors enriched."
  input {
    int post_id
    int offset?=0
    int limit?=50
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "post_visible" {
      input = { user_id: $u.id, post_id: $input.post_id }
    } as $p
    db.query "comment" {
      where = $db.comment.post_id == $p.id && $db.comment.status == "active"
      sort = { created_at: "asc" }
      return = { type: "list" }
    } as $rows
    var $window { value = ($rows|slice:$input.offset:$input.limit) }
    var $items { value = [] }
    foreach ($window) {
      each as $c {
        db.get "user" {
          field_name = "id"
          field_value = $c.author_id
        } as $author
        var.update $items {
          value = $items|push:{
            comment: $c,
            author: { id: $author.id, name: $author.name, avatar: $author.avatar }
          }
        }
      }
    }
    var $resp { value = { items: $items, total: ($rows|count) } }
  }
  response = $resp
  guid = "SV4y-Pb5RDs9Q8puYMctfOMEj5c"
}
