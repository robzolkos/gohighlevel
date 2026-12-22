# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/conversation-ai.json @ 192cd68b065a7423c543d82721eb8644cdc883c7
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module ConversationAi
      AppointmentBookingDto = Data.define(:action_id, :calendar_id, :only_send_link, :trigger_workflow, :workflow_ids, :sleep_after_booking, :sleep_time_unit, :sleep_time, :transfer_bot, :transfer_agent, :reschedule_enabled, :cancel_enabled)
    end
  end
end
