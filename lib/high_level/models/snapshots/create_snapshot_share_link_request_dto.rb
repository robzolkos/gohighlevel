# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/snapshots.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module Models
    module Snapshots
      CreateSnapshotShareLinkRequestDto = Data.define(:snapshot_id, :share_type, :relationship_number, :share_location_id)
    end
  end
end
