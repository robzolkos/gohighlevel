# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/phone-system-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module PhoneSystem
        ListNumberItemResponseDto = Data.define(:phone_number, :friendly_name, :sid, :country_code, :capabilities, :type, :is_default_number, :linked_user, :linked_ring_all_users, :inbound_call_service, :forwarding_number, :is_group_conversation_enabled, :address_sid, :bundle_sid, :date_added, :date_updated, :date_created, :origin)
      end
    end
  end
end
