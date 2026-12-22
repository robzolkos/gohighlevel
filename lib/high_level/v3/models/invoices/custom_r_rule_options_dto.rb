# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/invoices-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Models
      module Invoices
        CustomRRuleOptionsDto = Data.define(:interval_type, :interval, :start_date, :start_time, :end_date, :end_time, :day_of_month, :day_of_week, :num_of_week, :month_of_year, :count, :days_before, :use_start_as_primary_user_accepted, :end_type)
      end
    end
  end
end
