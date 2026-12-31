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
end
