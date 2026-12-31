# frozen_string_literal: true

module SellerLedger
  class Client
    module SalesTax
      def calculate_sales_tax(params)
        post("/v1/sales-tax/calculate", params)
      end
    end
  end
end
