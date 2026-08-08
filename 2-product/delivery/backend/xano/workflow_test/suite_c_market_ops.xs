workflow_test "suite_c_market_ops" {
  stack {
    var $stamp { value = ((now|to_ms)|to_text) }
    db.add "user" {
      data = { phone: ("tcp" ~ $stamp), name: "Pro User", status: "active", age_confirmed: true }
    } as $pu
    db.add "user" {
      data = { phone: ("tca" ~ $stamp), name: "Reviewer A", status: "active", age_confirmed: true }
    } as $ra
    db.add "user" {
      data = { phone: ("tcb" ~ $stamp), name: "Reviewer B", status: "active", age_confirmed: true }
    } as $rb
    db.add "provider_profile" {
      data = { user_id: $pu.id, display_name: "Test Electrician", verification_status: "verified", verify_method: "admin", status: "active", avg_rating: 0, review_count: 0, enquiry_count: 0, subscription_plan: "trial", subscription_status: "trial" }
    } as $prof
    db.add "review" {
      data = { provider_id: $prof.id, author_id: $ra.id, rating: 5, body: "Excellent", status: "active", provider_response: "", responded_at: 0 }
    } as $rev1
    db.add "review" {
      data = { provider_id: $prof.id, author_id: $rb.id, rating: 3, body: "Okay", status: "active", provider_response: "", responded_at: 0 }
    } as $rev2
    function.call "provider_recompute_rating" {
      input = { provider_id: $prof.id }
    } as $agg
    expect.to_equal ($agg.review_count) { value = 2 }
    expect.to_equal ($agg.avg_rating) { value = 4 }
    function.call "conversation_touch" {
      input = { kind: "direct", user_x: $ra.id, user_y: $rb.id, ref_id: 0 }
    } as $convo1
    function.call "conversation_touch" {
      input = { kind: "direct", user_x: $rb.id, user_y: $ra.id, ref_id: 0 }
    } as $convo2
    expect.to_equal ($convo2.id) { value = $convo1.id }
    db.add "user" {
      data = { phone: ("tcn" ~ $stamp), name: "Notify Me", status: "active", age_confirmed: true }
    } as $n1
    function.call "notify" {
      input = { user_id: $n1.id, category: "message", title: "Test message notif", body: "", ref: null }
    } as $nid1
    expect.to_be_greater_than ($nid1) { value = 0 }
    db.add "notification_pref" {
      data = { user_id: $n1.id, category: "reaction", mode: "off" }
    } as $pref_off
    function.call "notify" {
      input = { user_id: $n1.id, category: "reaction", title: "Should be skipped", body: "", ref: null }
    } as $nid2
    expect.to_equal ($nid2) { value = 0 }
    db.add "notification_pref" {
      data = { user_id: $n1.id, category: "event", mode: "daily" }
    } as $pref_daily
    function.call "notify" {
      input = { user_id: $n1.id, category: "event", title: "Event for digest", body: "", ref: null }
    } as $nid3
    expect.to_be_greater_than ($nid3) { value = 0 }
    function.call "digest_compile" {
      input = { mode: "daily" }
    } as $digest
    expect.to_be_greater_than ($digest.digests_sent) { value = 0 }
    db.add "locality" {
      data = { name: "Eraseville", kind: "society", city: "Testville", state: "TS", status: "active" }
    } as $loc_e
    db.add "user" {
      data = { phone: ("tcd" ~ $stamp), name: "Delete Me", email: "delete.me@example.com", status: "active", age_confirmed: true }
    } as $d1
    db.add "membership" {
      data = { user_id: $d1.id, locality_id: $loc_e.id, trust_tier: "member", role: "member", status: "active", tier_method: "none", address_label: "B-101" }
    } as $dm1
    function.call "anonymize_user" {
      input = { user_id: $d1.id }
    } as $anon
    expect.to_be_true ($anon.anonymized)
    db.get "user" {
      field_name = "id"
      field_value = $d1.id
    } as $d1_after
    expect.to_equal ($d1_after.name) { value = "Former neighbour" }
    expect.to_equal ($d1_after.status) { value = "deleted" }
    expect.to_start_with ($d1_after.phone) { value = "del:" }
    db.get "membership" {
      field_name = "id"
      field_value = $dm1.id
    } as $dm1_after
    expect.to_equal ($dm1_after.status) { value = "left" }
    api.call "health" verb=GET {
      api_group = "public"
    } as $health
    expect.to_be_defined ($health)
    api.call "categories_list" verb=GET {
      api_group = "public"
    } as $cats
    expect.to_be_defined ($cats)
    api.call "legal_notice" verb=GET {
      api_group = "public"
    } as $legal
    expect.to_be_defined ($legal)
    db.add "locality" {
      data = { name: "Sweepville", kind: "locality", city: "Testville", state: "TS", status: "active" }
    } as $loc_s
    db.add "user" {
      data = { phone: ("tcs" ~ $stamp), name: "Sweep Seller", status: "active", age_confirmed: true }
    } as $seller
    db.add "listing" {
      data = { seller_id: $seller.id, locality_id: $loc_s.id, title: "Old sofa", description: "past its ttl", category: "furniture", price: 100, price_kind: "fixed", scope: "nearby", status: "active", expires_at: 1000, sold_at: 0 }
    } as $old_listing
    db.add "user" {
      data = { phone: ("tcq" ~ $stamp), name: "Due Deletion", status: "active", age_confirmed: true }
    } as $du
    db.add "deletion_request" {
      data = { user_id: $du.id, scheduled_at: 1000, status: "pending", processed_at: 0 }
    } as $dr
    db.add "user" {
      data = { phone: ("tcg" ~ $stamp), name: "Grace Pro", status: "active", age_confirmed: true }
    } as $gp
    db.add "provider_profile" {
      data = { user_id: $gp.id, display_name: "Expiring Pro", verification_status: "verified", verify_method: "admin", status: "active", avg_rating: 0, review_count: 0, enquiry_count: 0, subscription_plan: "basic", subscription_status: "active", subscription_expires_at: 1000 }
    } as $gpp
    task.call "maintenance_daily" as $daily_run
    db.get "listing" {
      field_name = "id"
      field_value = $old_listing.id
    } as $listing_after
    expect.to_equal ($listing_after.status) { value = "expired" }
    db.get "deletion_request" {
      field_name = "id"
      field_value = $dr.id
    } as $dr_after
    expect.to_equal ($dr_after.status) { value = "processed" }
    db.get "user" {
      field_name = "id"
      field_value = $du.id
    } as $du_after
    expect.to_be_true ($du_after.anonymized)
    db.get "provider_profile" {
      field_name = "id"
      field_value = $gpp.id
    } as $gpp_after
    expect.to_equal ($gpp_after.subscription_status) { value = "grace" }
    function.call "sweep_hourly" {
      input = {}
    } as $hourly
    expect.to_be_defined ($hourly)
  }
  tags = ["providers", "messages", "notifications", "dpdp", "api", "sweeps"]
  guid = "I3p065YwIRa7Yn-7AgW5WHbFpmE"
}
