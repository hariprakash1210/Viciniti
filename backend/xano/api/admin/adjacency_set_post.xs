query "adjacency_set" verb=POST {
  api_group = "admin"
  auth = "user"
  description = "Replace a locality's adjacency set. Edges are written symmetrically (both directions)."
  input {
    int locality_id
    int[] adjacent_ids
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.get "locality" {
      field_name = "id"
      field_value = $input.locality_id
    } as $loc
    precondition ($loc != null) {
      error_type = "notfound"
      error = "Locality not found"
    }
    var $unique_ids { value = ($input.adjacent_ids|unique) }
    foreach ($unique_ids) {
      each as $adj_id {
        precondition (`$adj_id != $input.locality_id`) {
          error_type = "inputerror"
          error = "A locality cannot be adjacent to itself"
        }
        db.get "locality" {
          field_name = "id"
          field_value = $adj_id
        } as $adj_loc
        precondition (`$adj_loc != null`) {
          error_type = "inputerror"
          error = "Unknown adjacent locality"
        }
      }
    }
    db.query "locality_adjacency" {
      where = $db.locality_adjacency.locality_id == $input.locality_id || $db.locality_adjacency.adjacent_id == $input.locality_id
      return = { type: "list" }
    } as $existing
    foreach ($existing) {
      each as $edge {
        db.del "locality_adjacency" {
          field_name = "id"
          field_value = $edge.id
        }
      }
    }
    foreach ($unique_ids) {
      each as $adj_id {
        db.add "locality_adjacency" {
          data = { locality_id: $input.locality_id, adjacent_id: $adj_id }
        } as $e1
        db.add "locality_adjacency" {
          data = { locality_id: $adj_id, adjacent_id: $input.locality_id }
        } as $e2
      }
    }
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "adjacency_set", entity: "locality", entity_id: $input.locality_id, meta: { adjacent_ids: $unique_ids } }
    } as $audit_id
    var $resp { value = { locality_id: $input.locality_id, adjacent_ids: $unique_ids } }
  }
  response = $resp
  guid = "kTTLN2nIp1X3CDanlB-SpAdEK6M"
}
