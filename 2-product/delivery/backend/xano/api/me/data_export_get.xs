query "data_export" verb=GET {
  api_group = "me"
  auth = "user"
  description = "DPDP data-access right: self-serve JSON export of the user's personal data. Messages include only those the user sent (the other party's messages are their data)."
  input {
  }
  stack {
    function.run "current_user" {
      input = {}
    } as $u
    db.get "membership" {
      field_name = "user_id"
      field_value = $u.id
    } as $m
    db.query "consent_record" {
      where = $db.consent_record.user_id == $u.id
      return = { type: "list" }
    } as $consents
    db.query "post" {
      where = $db.post.author_id == $u.id
      return = { type: "list" }
    } as $posts
    db.query "comment" {
      where = $db.comment.author_id == $u.id
      return = { type: "list" }
    } as $comments
    db.query "listing" {
      where = $db.listing.seller_id == $u.id
      return = { type: "list" }
    } as $listings
    db.query "review" {
      where = $db.review.author_id == $u.id
      return = { type: "list" }
    } as $reviews
    db.query "enquiry" {
      where = $db.enquiry.customer_id == $u.id
      return = { type: "list" }
    } as $enquiries
    db.query "message" {
      where = $db.message.sender_id == $u.id
      return = { type: "list" }
    } as $messages_sent
    db.get "provider_profile" {
      field_name = "user_id"
      field_value = $u.id
    } as $provider
    function.run "audit_write" {
      input = { actor_id: $u.id, action: "data_export", entity: "user", entity_id: $u.id, meta: null }
    } as $audit_id
    var $resp {
      value = {
        exported_at: now,
        user: $u,
        membership: $m,
        consents: $consents,
        posts: $posts,
        comments: $comments,
        listings: $listings,
        reviews: $reviews,
        enquiries: $enquiries,
        messages_sent: $messages_sent,
        provider_profile: $provider
      }
    }
  }
  response = $resp
  guid = "gP8O97mT4mQzNPrBvsEH2aJcuUY"
}
