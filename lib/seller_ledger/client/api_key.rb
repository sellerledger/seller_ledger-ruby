# frozen_string_literal: true

module SellerLedger
  class Client
    module ApiKey
      def revoke_api_key
        delete("/v1/api_key")
      end
    end
  end
end
