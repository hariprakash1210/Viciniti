workflow_test "suite_b_trust" {
  stack {
    db.add "locality" {
      data = { name: "Vis A", kind: "society", city: "Testville", state: "TS", status: "active" }
    } as $loc_a
    db.add "locality" {
      data = { name: "Vis B", kind: "locality", city: "Testville", state: "TS", status: "active" }
    } as $loc_b
    db.add "locality" {
      data = { name: "Vis C", kind: "locality", city: "Testville", state: "TS", status: "active" }
    } as $loc_c
    db.add "locality_adjacency" {
      data = { locality_id: $loc_a.id, adjacent_id: $loc_b.id }
    } as $e1
    db.add "locality_adjacency" {
      data = { locality_id: $loc_b.id, adjacent_id: $loc_a.id }
    } as $e2
    var $stamp { value = ((now|to_ms)|to_text) }
    db.add "user" {
      data = { phone: ("tb1" ~ $stamp), name: "Vis Tester", status: "active", age_confirmed: true }
    } as $u1
    db.add "membership" {
      data = { user_id: $u1.id, locality_id: $loc_a.id, trust_tier: "member", role: "member", status: "active", tier_method: "none" }
    } as $m1
    function.call "visible_locality_ids" {
      input = { user_id: $u1.id }
    } as $vis
    expect.to_equal ($vis.home_id) { value = $loc_a.id }
    expect.to_contain ($vis.adjacent_ids) { value = $loc_b.id }
    expect.to_contain ($vis.city_ids) { value = $loc_c.id }
    db.add "user" {
      data = { phone: ("tb2" ~ $stamp), name: "Author B", status: "active", age_confirmed: true }
    } as $u2
    db.add "post" {
      data = { author_id: $u1.id, locality_id: $loc_a.id, circle_id: 0, category: "update", scope: "locality", body: "home post", status: "active", comment_count: 0, reaction_count: 0 }
    } as $p_home
    db.add "post" {
      data = { author_id: $u2.id, locality_id: $loc_b.id, circle_id: 0, category: "update", scope: "nearby", body: "adjacent nearby post", status: "active", comment_count: 0, reaction_count: 0 }
    } as $p_adj
    db.add "post" {
      data = { author_id: $u2.id, locality_id: $loc_c.id, circle_id: 0, category: "update", scope: "city", body: "city-wide post", status: "active", comment_count: 0, reaction_count: 0 }
    } as $p_city
    function.call "post_visible" {
      input = { user_id: $u1.id, post_id: $p_home.id }
    } as $v1
    expect.to_equal ($v1.id) { value = $p_home.id }
    function.call "post_visible" {
      input = { user_id: $u1.id, post_id: $p_adj.id }
    } as $v2
    expect.to_equal ($v2.id) { value = $p_adj.id }
    function.call "post_visible" {
      input = { user_id: $u1.id, post_id: $p_city.id }
    } as $v3
    expect.to_equal ($v3.id) { value = $p_city.id }
    expect.to_throw {
      stack {
        db.add "locality" {
          data = { name: "Vis D far", kind: "locality", city: "Testville", state: "TS", status: "active" }
        } as $loc_d
        db.add "user" {
          data = { phone: ("tbd" ~ ((now|to_ms)|to_text)), name: "D Author", status: "active", age_confirmed: true }
        } as $ud
        db.add "user" {
          data = { phone: ("tbv" ~ ((now|to_ms)|to_text)), name: "A Viewer", status: "active", age_confirmed: true }
        } as $uv
        db.add "locality" {
          data = { name: "Vis A2", kind: "society", city: "Testville", state: "TS", status: "active" }
        } as $loc_a2
        db.add "membership" {
          data = { user_id: $uv.id, locality_id: $loc_a2.id, trust_tier: "member", role: "member", status: "active", tier_method: "none" }
        } as $mv
        db.add "post" {
          data = { author_id: $ud.id, locality_id: $loc_d.id, circle_id: 0, category: "update", scope: "locality", body: "locality-only post in D", status: "active", comment_count: 0, reaction_count: 0 }
        } as $p_locked
        function.call "post_visible" {
          input = { user_id: $uv.id, post_id: $p_locked.id }
        } as $should_fail
      }
      exception = "outside your neighbourhood"
    }
    db.add "locality" {
      data = { name: "Vouchville", kind: "society", city: "Testville", state: "TS", status: "active" }
    } as $loc_v
    db.add "user" {
      data = { phone: ("tv1" ~ $stamp), name: "Voucher One", status: "active", age_confirmed: true }
    } as $v_one
    db.add "user" {
      data = { phone: ("tv2" ~ $stamp), name: "Voucher Two", status: "active", age_confirmed: true }
    } as $v_two
    db.add "user" {
      data = { phone: ("tv3" ~ $stamp), name: "Voucher Three", status: "active", age_confirmed: true }
    } as $v_three
    db.add "user" {
      data = { phone: ("tvt" ~ $stamp), name: "Target Member", status: "active", age_confirmed: true }
    } as $target
    db.add "membership" {
      data = { user_id: $v_one.id, locality_id: $loc_v.id, trust_tier: "vouched", role: "member", status: "active", tier_method: "admin_confirm" }
    } as $mv1
    db.add "membership" {
      data = { user_id: $v_two.id, locality_id: $loc_v.id, trust_tier: "vouched", role: "member", status: "active", tier_method: "admin_confirm" }
    } as $mv2
    db.add "membership" {
      data = { user_id: $v_three.id, locality_id: $loc_v.id, trust_tier: "resident_verified", role: "member", status: "active", tier_method: "admin_confirm" }
    } as $mv3
    db.add "membership" {
      data = { user_id: $target.id, locality_id: $loc_v.id, trust_tier: "member", role: "member", status: "active", tier_method: "none" }
    } as $mt
    function.call "vouch_apply" {
      input = { voucher_id: $v_one.id, vouchee_id: $target.id }
    } as $r1
    expect.to_equal ($r1.vouches) { value = 1 }
    expect.to_be_false ($r1.promoted)
    function.call "vouch_apply" {
      input = { voucher_id: $v_two.id, vouchee_id: $target.id }
    } as $r2
    expect.to_be_false ($r2.promoted)
    function.call "vouch_apply" {
      input = { voucher_id: $v_three.id, vouchee_id: $target.id }
    } as $r3
    expect.to_equal ($r3.vouches) { value = 3 }
    expect.to_be_true ($r3.promoted)
    db.get "membership" {
      field_name = "id"
      field_value = $mt.id
    } as $mt_after
    expect.to_equal ($mt_after.trust_tier) { value = "vouched" }
    expect.to_equal ($mt_after.tier_method) { value = "vouch" }
    db.add "user" {
      data = { phone: ("tc1" ~ $stamp), name: "Consenting User", status: "active", age_confirmed: true }
    } as $c1
    db.add "consent_record" {
      data = { user_id: $c1.id, purpose: "community_content", notice_version: "v1-test", language: "en", status: "granted", withdrawn_at: 0 }
    } as $granted
    function.call "consent_check" {
      input = { user_id: $c1.id, purpose: "community_content" }
    } as $consent_ok
    expect.to_be_true ($consent_ok)
    expect.to_throw {
      stack {
        db.add "user" {
          data = { phone: ("tcw" ~ ((now|to_ms)|to_text)), name: "Withdrawn User", status: "active", age_confirmed: true }
        } as $c2
        db.add "consent_record" {
          data = { user_id: $c2.id, purpose: "community_content", notice_version: "v1-test", language: "en", status: "granted", withdrawn_at: 0 }
        } as $g2
        db.add "consent_record" {
          data = { user_id: $c2.id, purpose: "community_content", notice_version: "v1-test", language: "en", status: "withdrawn", withdrawn_at: now }
        } as $w2
        function.call "consent_check" {
          input = { user_id: $c2.id, purpose: "community_content" }
        } as $should_fail_consent
      }
      exception = "withdrawn"
    }
  }
  tags = ["trust", "visibility", "vouch", "consent"]
  guid = "P10zFzTK7IRfFWzxrUNkMcmNAT0"
}
