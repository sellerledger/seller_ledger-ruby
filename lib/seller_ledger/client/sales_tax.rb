# frozen_string_literal: true

module SellerLedger
  class Client
    module SalesTax
      def calculate_sales_tax(params)
        post("/v1/sales-tax/calculate", params)
      end

      def get_sales_tax_nexus
        get("/v1/sales-tax/nexus")
      end

      def list_sales_tax_jurisdictions(country_code = nil)
        get(["/v1/sales-tax/reports", country_code].compact.join("/"))
      end

      def list_sales_tax_periods(country_code, state_code)
        validate(country_code)
        validate(state_code)
        get("/v1/sales-tax/reports/#{country_code}/#{state_code}")
      end

      def get_current_sales_tax_report(country_code, state_code)
        get_sales_tax_report(country_code, state_code, "current")
      end

      def get_sales_tax_report(country_code, state_code, year, period = nil)
        validate(country_code)
        validate(state_code)
        validate(year)
        path = [country_code, state_code, year, period].compact.join("/")
        get("/v1/sales-tax/reports/#{path}")
      end
    end
  end
end
