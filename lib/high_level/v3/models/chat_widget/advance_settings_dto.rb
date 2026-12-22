# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/chat-widget-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module ChatWidget
        AdvanceSettingsDto = Data.define(:branding_title, :redirect, :enable_contact_form, :default_consent_check, :business_office_hours, :contact_form_options, :all_in_one_chat_types, :all_in_one_initial_msg, :contact_form_intro_message, :contact_form_system_message, :prefilled_message_text, :voice_ai_agent, :fb_page, :instagram_page, :play_notification_sound, :voice_ai_send_action_text, :a_two_p_compliance)
      end
    end
  end
end
