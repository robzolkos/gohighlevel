# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/marketplace-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Marketplace
        MigrateConnectionDto = Data.define(:type, :location_id, :app_id, :app_version_id, :account_id, :api_key, :basic_credentials, :access_token, :refresh_token, :expiry_in, :expiry_at, :scopes, :display_name, :is_default)
      end
    end
  end
end
