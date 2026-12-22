# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/calendars-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Calendars
        ServiceResponseDto = Data.define(:id, :location_id, :name, :description, :slug, :event_color, :cover_image, :service_category_id, :payment, :service_duration, :service_duration_unit, :pre_buffer, :pre_buffer_unit, :post_buffer, :post_buffer_unit, :is_private, :form_id, :variations, :staff)
      end
    end
  end
end
