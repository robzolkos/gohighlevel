# frozen_string_literal: true

# GENERATED FROM vendor/openapi/apps/v3/snapshots-v3.json @ 0af86a4cbd48c66a4071c7e509d1079f9f10ed17
# DO NOT EDIT — regenerate via bin/generate.

module HighLevel
  module V3
    module Resources
      class Snapshots < HighLevel::Resources::Base
        # Get Snapshots
        #
        # Get a list of all own and imported Snapshots
        def get_custom_snapshots(company_id: nil, **_opts)
          request(
            method: :get,
            path: "/snapshots/",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end

        # Create Snapshot Share Link
        #
        # Create a share link for snapshot
        def create_snapshot_share_link(body:, company_id: nil, **_opts)
          request(
            method: :post,
            path: "/snapshots/share/link",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            body: body,
            version: "v3"
          )
        end

        # Get Snapshot Push between Dates
        #
        # Get list of sub-accounts snapshot pushed in time period
        def get_snapshot_push(snapshot_id:, company_id: nil, from: nil, to: nil, last_doc: nil, limit: nil, **_opts)
          request(
            method: :get,
            path: "/snapshots/snapshot-status/#{snapshot_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id, "from" => from, "to" => to, "lastDoc" => last_doc, "limit" => limit }.compact,
            version: "v3"
          )
        end

        # Get Last Snapshot Push
        #
        # Get Latest Snapshot Push Status for a location id
        def get_latest_snapshot_push(snapshot_id:, location_id:, company_id: nil, **_opts)
          request(
            method: :get,
            path: "/snapshots/snapshot-status/#{snapshot_id}/location/#{location_id}",
            security: ["Agency-Access"],
            params: { "companyId" => company_id }.compact,
            version: "v3"
          )
        end
      end
    end
  end
end
