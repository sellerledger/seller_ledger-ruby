# frozen_string_literal: true

module SellerLedger
  class Client
    module Payouts
      def list_payouts(connection_id, params = {})
        validate(connection_id)
        paginated_request(
          "/v1/connections/#{connection_id}/payouts",
          params,
          "payouts"
        )
      end

      def create_payout(connection_id, params)
        validate(connection_id)
        post("/v1/connections/#{connection_id}/payouts", params)
      end

      def update_payout(connection_id, payout_id, params)
        validate(connection_id)
        validate(payout_id)
        put("/v1/connections/#{connection_id}/payouts/#{payout_id}", params)
      end

      def get_payout(connection_id, payout_id)
        validate(connection_id)
        validate(payout_id)
        get("/v1/connections/#{connection_id}/payouts/#{payout_id}")
      end

      def delete_payout(connection_id, payout_id)
        validate(connection_id)
        validate(payout_id)
        delete("/v1/connections/#{connection_id}/payouts/#{payout_id}")
      end
    end
  end
end
