# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/phone-system-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class PhoneSystem < HighLevel::Resources::Base
        # List number pools
        #
        # Returns number pools for the location. Requires locationId as a query parameter.
        def get_number_pool_list(location_id: nil, **_opts)
          request(
            method: :get,
            path: "/phone-system/number-pools",
            security: ["Location-Access"],
            params: { "locationId" => location_id }.compact
          )
        end

        # List available phone numbers
        #
        # Search Twilio inventory for purchasable phone numbers in a country for the given location.
        def list_available_numbers_for_a_country(location_id:, first_part: nil, last_part: nil, anywhere: nil, number_types: nil, sms_enabled: nil, mms_enabled: nil, voice_enabled: nil, country_code: nil, **_opts)
          request(
            method: :get,
            path: "/phone-system/numbers/location/#{location_id}/available",
            security: ["Location-Access"],
            params: { "firstPart" => first_part, "lastPart" => last_part, "anywhere" => anywhere, "numberTypes" => number_types, "smsEnabled" => sms_enabled, "mmsEnabled" => mms_enabled, "voiceEnabled" => voice_enabled, "countryCode" => country_code }.compact
          )
        end

        # Purchase number for location
        #
        # Purchase number for location. With `version: v3`, the HTTP 201 body is the standard success envelope (`status`, `data`, `message`, `statusCode`). The v3 purchase fields live under `data`: `number`, `locationId`, `id`, and `underLcAccount` (renamed from under_ghl_account).
        def purchase_number_for_location(location_id:, body:, **_opts)
          request(
            method: :post,
            path: "/phone-system/numbers/location/#{location_id}/purchase",
            security: ["Location-Access"],
            body: body,
            version: "v3"
          )
        end

        # List active numbers
        #
        # List active numbers. With `version: v3`, the HTTP 200 body is the standard success envelope (`status`, `data`, `message`, `statusCode`). The v3 list payload is under `data`; `isUnderGhl` is renamed to `isUnderLc` per AIP naming convention.
        def active_numbers(location_id:, page_size: nil, page: nil, search_filter: nil, skip_number_pool: nil, include_rcs_sender_ids: nil, **_opts)
          request(
            method: :get,
            path: "/phone-system/numbers/location/#{location_id}",
            security: ["Location-Access"],
            params: { "pageSize" => page_size, "page" => page, "searchFilter" => search_filter, "skipNumberPool" => skip_number_pool, "includeRcsSenderIds" => include_rcs_sender_ids }.compact,
            version: "v3"
          )
        end
      end
    end
  end
end
