query "dashboard" verb=GET {
  api_group = "admin"
  auth = "user"
  description = "Operational counts across the platform (each a separate count query — FB-023-safe)."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    function.run "require_platform_admin" {
      input = { user_id: $u.id }
    } as $admin
    db.query "user" {
      where = $db.user.status == "active"
      return = { type: "count" }
    } as $users_active
    db.query "membership" {
      where = $db.membership.status == "active"
      return = { type: "count" }
    } as $memberships
    db.query "locality" {
      return = { type: "count" }
    } as $localities
    db.query "post" {
      where = $db.post.status == "active"
      return = { type: "count" }
    } as $posts
    db.query "listing" {
      where = $db.listing.status == "active"
      return = { type: "count" }
    } as $listings
    db.query "provider_profile" {
      where = $db.provider_profile.status == "active"
      return = { type: "count" }
    } as $providers
    db.query "provider_profile" {
      where = $db.provider_profile.verification_status == "verified"
      return = { type: "count" }
    } as $providers_verified
    db.query "enquiry" {
      return = { type: "count" }
    } as $enquiries
    db.query "report" {
      where = $db.report.status == "new" || $db.report.status == "under_review"
      return = { type: "count" }
    } as $reports_open
    db.query "grievance" {
      where = $db.grievance.status != "resolved"
      return = { type: "count" }
    } as $grievances_open
    db.query "verification_request" {
      where = $db.verification_request.status == "pending"
      return = { type: "count" }
    } as $verifications_pending
    db.query "deletion_request" {
      where = $db.deletion_request.status == "pending"
      return = { type: "count" }
    } as $deletions_pending
    var $resp {
      value = {
        users_active: $users_active,
        memberships: $memberships,
        localities: $localities,
        posts_active: $posts,
        listings_active: $listings,
        providers_active: $providers,
        providers_verified: $providers_verified,
        enquiries_total: $enquiries,
        reports_open: $reports_open,
        grievances_open: $grievances_open,
        verifications_pending: $verifications_pending,
        deletions_pending: $deletions_pending
      }
    }
  }
  response = $resp
  guid = "Ar6x9PrWp0LLPzuUVIeHkqJc5S0"
}
