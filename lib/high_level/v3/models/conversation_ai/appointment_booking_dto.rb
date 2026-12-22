# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/conversation-ai-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module ConversationAi
        AppointmentBookingDto = Data.define(:action_id, :calendar_id, :only_send_link, :trigger_workflow, :workflow_ids, :sleep_after_booking, :sleep_time_unit, :sleep_time, :transfer_bot, :transfer_agent, :reschedule_enabled, :cancel_enabled)
      end
    end
  end
end
