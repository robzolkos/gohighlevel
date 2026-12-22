# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/contacts-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Contacts
        GetEventSchema = Data.define(:id, :calendar_id, :status, :title, :assigned_user_id, :notes, :start_time, :end_time, :address, :location_id, :contact_id, :group_id, :appointment_status, :users, :date_added, :date_updated, :assigned_resources)
      end
    end
  end
end
