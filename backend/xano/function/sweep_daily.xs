function "sweep_daily" {
  description = "Daily maintenance sweep (consolidated per instance task quota, ASM-045): expire listings + enquiries, subscription lifecycle (active→grace→expired), DPDP deletion sweeper, IT-Rules SLA watchdog."
  input {
  }
  stack {
    var $now_ref { value = now }
    db.query "listing" {
      where = ($db.listing.status == "active" || $db.listing.status == "reserved") && $db.listing.expires_at > 0 && $db.listing.expires_at < $now_ref
      return = { type: "list" }
    } as $due_listings
    foreach ($due_listings) {
      each as $lst {
        db.edit "listing" {
          field_name = "id"
          field_value = $lst.id
          data = { status: "expired" }
        }
      }
    }
    function.run "config_get" {
      input = { key: "enquiry_ttl_days", fallback: 14 }
    } as $enq_ttl_days
    var $enq_ttl_hours { value = $enq_ttl_days * 24 }
    var $enq_cutoff { value = (now|transform_timestamp:("-" ~ ($enq_ttl_hours|to_text) ~ " hours")) }
    db.query "enquiry" {
      where = ($db.enquiry.status == "new" || $db.enquiry.status == "responded") && $db.enquiry.created_at < $enq_cutoff
      return = { type: "list" }
    } as $due_enquiries
    foreach ($due_enquiries) {
      each as $enq {
        db.edit "enquiry" {
          field_name = "id"
          field_value = $enq.id
          data = { status: "expired", closed_at: now }
        }
      }
    }
    db.query "provider_profile" {
      where = ($db.provider_profile.subscription_status == "trial" || $db.provider_profile.subscription_status == "active" || $db.provider_profile.subscription_status == "grace") && $db.provider_profile.subscription_expires_at > 0 && $db.provider_profile.subscription_expires_at < $now_ref
      return = { type: "list" }
    } as $due_subs
    foreach ($due_subs) {
      each as $prov {
        conditional {
          if (`$prov.subscription_status == "active"`) {
            db.edit "provider_profile" {
              field_name = "id"
              field_value = $prov.id
              data = { subscription_status: "grace", subscription_expires_at: ($now_ref|add_secs_to_timestamp:604800) }
            }
            function.run "notify" {
              input = { user_id: $prov.user_id, category: "system", title: "Subscription in grace period", body: "Renew within 7 days to stay in the verified directory.", ref: null }
            } as $n1
          }
          else {
            db.edit "provider_profile" {
              field_name = "id"
              field_value = $prov.id
              data = { subscription_status: "expired" }
            }
            function.run "notify" {
              input = { user_id: $prov.user_id, category: "system", title: "Subscription expired", body: "Renew to restore your directory placement.", ref: null }
            } as $n2
          }
        }
      }
    }
    db.query "deletion_request" {
      where = $db.deletion_request.status == "pending" && $db.deletion_request.scheduled_at > 0 && $db.deletion_request.scheduled_at < $now_ref
      return = { type: "list" }
    } as $due_deletions
    foreach ($due_deletions) {
      each as $del_req {
        function.run "anonymize_user" {
          input = { user_id: $del_req.user_id }
        } as $anon_result
        db.edit "deletion_request" {
          field_name = "id"
          field_value = $del_req.id
          data = { status: "processed", processed_at: now }
        }
      }
    }
    db.query "grievance" {
      where = ($db.grievance.status == "open" && $db.grievance.ack_due_at > 0 && $db.grievance.ack_due_at < $now_ref) || ($db.grievance.status != "resolved" && $db.grievance.resolve_due_at > 0 && $db.grievance.resolve_due_at < $now_ref)
      return = { type: "count" }
    } as $overdue_grievances
    var $stale_cutoff { value = (now|transform_timestamp:"-20 hours") }
    db.query "report" {
      where = $db.report.status == "new" && $db.report.created_at < $stale_cutoff
      return = { type: "count" }
    } as $stale_reports
    conditional {
      if ($overdue_grievances > 0 || $stale_reports > 0) {
        db.query "user" {
          where = $db.user.is_platform_admin == true && $db.user.status == "active"
          return = { type: "list" }
        } as $admins
        foreach ($admins) {
          each as $admin {
            function.run "notify" {
              input = {
                user_id: $admin.id,
                category: "moderation",
                title: "SLA watch: action needed",
                body: ($overdue_grievances|to_text) ~ " overdue grievances, " ~ ($stale_reports|to_text) ~ " stale reports",
                ref: null
              }
            } as $nid
          }
        }
      }
    }
    var $resp {
      value = {
        listings_expired: ($due_listings|count),
        enquiries_expired: ($due_enquiries|count),
        subscriptions_processed: ($due_subs|count),
        deletions_processed: ($due_deletions|count),
        overdue_grievances: $overdue_grievances,
        stale_reports: $stale_reports
      }
    }
  }
  response = $resp
  guid = "5DpV27pcVjViJH80mpL0L282ZaE"
}
