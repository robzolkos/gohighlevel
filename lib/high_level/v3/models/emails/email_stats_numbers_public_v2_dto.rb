# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/emails-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Emails
        EmailStatsNumbersPublicV2Dto = Data.define(:sent, :accepted, :delivered, :opened, :clicked, :unsubscribed, :complained, :permanent_fail, :temporary_fail, :rejected, :failed, :replied, :open_rate, :click_rate, :unsubscribe_rate, :complaint_rate, :bounce_rate, :reply_rate)
      end
    end
  end
end
