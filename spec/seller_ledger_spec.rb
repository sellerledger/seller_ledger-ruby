# frozen_string_literal: true

RSpec.describe SellerLedger do
  describe ".new" do
    it "returns a client" do
      expect(SellerLedger.new("token")).to be_a(SellerLedger::Client)
    end

    it "defaults to the production api host" do
      stub = stub_request(:get, "https://api.sellerledger.com/v1/business")
        .to_return(status: 200, body: "{}", headers: { "Content-Type" => "application/json" })

      SellerLedger.new("token").get_business

      expect(stub).to have_been_requested
    end

    it "routes requests to a custom url" do
      stub = stub_request(:get, "https://example.test/v1/business")
        .to_return(status: 200, body: "{}", headers: { "Content-Type" => "application/json" })

      SellerLedger.new("token", url: "https://example.test").get_business

      expect(stub).to have_been_requested
    end
  end
end
