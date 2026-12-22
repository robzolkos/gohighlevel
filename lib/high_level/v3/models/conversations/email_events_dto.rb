# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversations-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Conversations
        EmailEventsDto = Data.define(:delivered, :opened, :clicked, :replied, :failed, :accepted, :rejected, :unsubscribed, :complained, :stored)
      end
    end
  end
end
