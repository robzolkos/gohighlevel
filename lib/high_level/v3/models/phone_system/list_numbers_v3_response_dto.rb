# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/phone-system-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module PhoneSystem
        ListNumbersV3ResponseDto = Data.define(:numbers, :is_under_lc, :page_size, :page, :account_status, :rcs_sender_ids, :total)
      end
    end
  end
end
