# frozen_string_literal: true

RSpec.describe SellerLedger::Client::ApiKey do
  describe "#revoke_api_key" do
    it "deletes the key making the request" do
      stub_json(:delete, "/v1/api_key", body: { "api_key" => { "revoked" => true } })

      expect(client.revoke_api_key).to eq("api_key" => { "revoked" => true })
    end
  end
end
