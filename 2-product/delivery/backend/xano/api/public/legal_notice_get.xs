query "legal_notice" verb=GET {
  api_group = "public"
  description = "Current consent-notice version and the processing purposes (DPDP transparency surface)."
  input {
  }
  stack {
    function.run "config_get" {
      input = { key: "notice_version", fallback: "v1" }
    } as $version
    var $resp {
      value = {
        notice_version: $version,
        purposes: [
          { key: "account_service", required: true, description: "Operate your account, authentication, and safety" },
          { key: "community_content", required: false, description: "Publish your posts, comments, and reactions to your neighbourhood" },
          { key: "provider_directory", required: false, description: "Show your provider profile and reviews in the local directory" },
          { key: "marketing", required: false, description: "Send you promotional communications" },
          { key: "analytics", required: false, description: "Use your activity for product analytics" }
        ]
      }
    }
  }
  response = $resp
  guid = "jHvzM-ZTys2pU40zdML6i6fJdqE"
}
