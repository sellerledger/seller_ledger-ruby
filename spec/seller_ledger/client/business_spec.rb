# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Business do
  describe "#get_business" do
    it "requests the business details" do
      stub_json(:get, "/v1/business", body: { "name" => "Acme" })

      expect(client.get_business).to eq("name" => "Acme")
    end
  end
end
