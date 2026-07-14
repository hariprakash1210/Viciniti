query "circle_create" verb=POST {
  api_group = "circles"
  auth = "user"
  description = "Create a circle (vouched+ only). Privacy and scope are immutable after creation (Nextdoor lesson). Creator becomes the circle admin."
  input {
    text name filters=trim
    text description?
    text privacy?="open"
    text scope?="locality"
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_tier" {
      input = { user_id: $u.id, min_tier: "vouched" }
    } as $m
    precondition (($input.name|strlen) >= 3) {
      error_type = "inputerror"
      error = "Circle name is too short"
    }
    var $valid_privacy { value = ["open", "private"] }
    precondition (($valid_privacy|some:$$ == $input.privacy) == true) {
      error_type = "inputerror"
      error = "Invalid privacy"
    }
    var $valid_scopes { value = ["locality", "nearby", "city"] }
    precondition (($valid_scopes|some:$$ == $input.scope) == true) {
      error_type = "inputerror"
      error = "Invalid scope"
    }
    db.transaction {
      stack {
        db.add "circle" {
          data = {
            locality_id: $m.locality_id,
            name: $input.name,
            description: $input.description,
            privacy: $input.privacy,
            scope: $input.scope,
            created_by: $u.id,
            status: "active",
            member_count: 1
          }
        } as $circle
        db.add "circle_member" {
          data = {
            circle_id: $circle.id,
            user_id: $u.id,
            role: "admin",
            status: "active"
          }
        } as $cm
      }
    }
    var $resp { value = $circle }
  }
  response = $resp
  guid = "znHqkV9ZDJDoq1gHORlCzmegQ48"
}
