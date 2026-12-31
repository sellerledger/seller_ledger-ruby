# frozen_string_literal: true

RSpec.describe SellerLedger::Client::SalesTax do
  describe "#calculate_sales_tax" do
    it "posts the order params to the calculate endpoint" do
      stub = stub_request(:post, "#{base_url}/v1/sales-tax/calculate")
        .with(body: { "ship_to_country_code" => "US", "items_subtotal" => 100 })
        .to_return(status: 200, body: { "tax" => { "amount_to_collect" => 8.8 } }.to_json, headers: json_headers)

      result = client.calculate_sales_tax(ship_to_country_code: "US", items_subtotal: 100)

      expect(result).to eq("tax" => { "amount_to_collect" => 8.8 })
      expect(stub).to have_been_requested
    end
  end

  describe "#get_sales_tax_nexus" do
    it "requests /v1/sales-tax/nexus" do
      stub = stub_json(:get, "/v1/sales-tax/nexus")

      client.get_sales_tax_nexus

      expect(stub).to have_been_requested
    end
  end

  describe "#list_sales_tax_jurisdictions" do
    it "requests /v1/sales-tax/reports" do
      stub = stub_json(:get, "/v1/sales-tax/reports")

      client.list_sales_tax_jurisdictions

      expect(stub).to have_been_requested
    end
  end

  describe "#list_sales_tax_jurisdictions in a country" do
    it "requests /v1/sales-tax/reports/US" do
      stub = stub_json(:get, "/v1/sales-tax/reports/US")

      client.list_sales_tax_jurisdictions("US")

      expect(stub).to have_been_requested
    end
  end

  describe "#list_sales_tax_periods" do
    it "requests /v1/sales-tax/reports/US/OK" do
      stub = stub_json(:get, "/v1/sales-tax/reports/US/OK")

      client.list_sales_tax_periods("US", "OK")

      expect(stub).to have_been_requested
    end
  end

  describe "#get_current_sales_tax_report" do
    it "requests /v1/sales-tax/reports/US/OK/current" do
      stub = stub_json(:get, "/v1/sales-tax/reports/US/OK/current")

      client.get_current_sales_tax_report("US", "OK")

      expect(stub).to have_been_requested
    end
  end

  describe "#get_sales_tax_report for a year" do
    it "requests /v1/sales-tax/reports/US/OK/2026" do
      stub = stub_json(:get, "/v1/sales-tax/reports/US/OK/2026")

      client.get_sales_tax_report("US", "OK", 2026)

      expect(stub).to have_been_requested
    end
  end

  describe "#get_sales_tax_report for a period" do
    it "requests /v1/sales-tax/reports/US/OK/2026/june" do
      stub = stub_json(:get, "/v1/sales-tax/reports/US/OK/2026/june")

      client.get_sales_tax_report("US", "OK", 2026, "june")

      expect(stub).to have_been_requested
    end
  end

  it "refuses a blank country, state or year" do
    expect { client.list_sales_tax_periods("US", "") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_sales_tax_report(nil, "OK", 2026) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_sales_tax_report("US", "OK", nil) }.to raise_error(SellerLedger::Errors::ValueError)
  end
end
