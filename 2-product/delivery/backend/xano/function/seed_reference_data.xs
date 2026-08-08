function "seed_reference_data" {
  description = "Idempotent seeder: ~20 Indian home-service provider categories (RESEARCH §8) + app_config defaults. Safe to run repeatedly (upserts by slug/key)."
  input {
  }
  stack {
    var $categories {
      value = [
        { slug: "maid_cook", name: "Maid / Cook", name_hi: "मेड / रसोइया", sort: 10 },
        { slug: "nanny_eldercare", name: "Nanny / Elder care", name_hi: "आया / बुज़ुर्ग देखभाल", sort: 20 },
        { slug: "driver", name: "Driver", name_hi: "ड्राइवर", sort: 30 },
        { slug: "plumber", name: "Plumber", name_hi: "प्लम्बर", sort: 40 },
        { slug: "electrician", name: "Electrician", name_hi: "इलेक्ट्रीशियन", sort: 50 },
        { slug: "carpenter", name: "Carpenter", name_hi: "बढ़ई", sort: 60 },
        { slug: "painter", name: "Painter", name_hi: "पेंटर", sort: 70 },
        { slug: "ac_appliance", name: "AC & Appliance repair", name_hi: "एसी / उपकरण मरम्मत", sort: 80 },
        { slug: "pest_control", name: "Pest control", name_hi: "कीट नियंत्रण", sort: 90 },
        { slug: "house_cleaning", name: "House cleaning", name_hi: "घर की सफाई", sort: 100 },
        { slug: "tutor", name: "Tutor", name_hi: "ट्यूटर", sort: 110 },
        { slug: "priest", name: "Priest / Pandit", name_hi: "पुजारी / पंडित", sort: 120 },
        { slug: "tailor", name: "Tailor", name_hi: "दर्ज़ी", sort: 130 },
        { slug: "laundry_istri", name: "Laundry / Istri", name_hi: "धुलाई / इस्त्री", sort: 140 },
        { slug: "vehicle_wash", name: "Car / Bike wash", name_hi: "गाड़ी धुलाई", sort: 150 },
        { slug: "daily_delivery", name: "Milk / Tiffin / Water delivery", name_hi: "दूध / टिफ़िन / पानी", sort: 160 },
        { slug: "packers_movers", name: "Packers & Movers", name_hi: "पैकर्स एंड मूवर्स", sort: 170 },
        { slug: "beautician", name: "Beautician at home", name_hi: "ब्यूटीशियन", sort: 180 },
        { slug: "fitness_yoga", name: "Yoga / Fitness trainer", name_hi: "योग / फ़िटनेस", sort: 190 },
        { slug: "gardener", name: "Gardener", name_hi: "माली", sort: 200 }
      ]
    }
    foreach ($categories) {
      each as $cat {
        db.add_or_edit "provider_category" {
          field_name = "slug"
          field_value = $cat.slug
          data = {
            slug: $cat.slug,
            name: $cat.name,
            name_hi: $cat.name_hi,
            sort: $cat.sort,
            status: "active"
          }
        }
      }
    }
    var $configs {
      value = [
        { key: "vouch_threshold", value: 3 },
        { key: "report_autohide_n", value: 3 },
        { key: "otp_ttl_secs", value: 300 },
        { key: "otp_max_attempts", value: 5 },
        { key: "listing_ttl_days", value: 45 },
        { key: "enquiry_ttl_days", value: 14 },
        { key: "deletion_grace_days", value: 30 },
        { key: "notice_version", value: "v1-2026-07" },
        { key: "trial_days", value: 30 },
        { key: "dev_otp_echo", value: true }
      ]
    }
    foreach ($configs) {
      each as $cfg {
        db.add_or_edit "app_config" {
          field_name = "key"
          field_value = $cfg.key
          data = {
            key: $cfg.key,
            value: $cfg.value
          }
        }
      }
    }
    db.get "app_config" {
      field_name = "key"
      field_value = "otp_pepper"
    } as $existing_pepper
    conditional {
      if ($existing_pepper == null) {
        security.create_uuid as $pepper_a
        security.create_uuid as $pepper_b
        db.add "app_config" {
          data = {
            key: "otp_pepper",
            value: ($pepper_a ~ $pepper_b)
          }
        } as $pepper_row
      }
    }
    var $resp { value = { categories: ($categories|count), configs: (($configs|count) + 1) } }
  }
  response = $resp
  guid = "krFr5Ohd8DoGABaRUoT_Ih2sJDs"
}
