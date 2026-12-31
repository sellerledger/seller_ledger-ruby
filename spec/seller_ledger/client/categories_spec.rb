# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Categories do
  describe "#list_categories" do
    it "requests the paginated categories collection" do
      stub_request(:get, "#{base_url}/v1/categories")
        .to_return(status: 200, body: { "categories" => [{ "id" => "1" }] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_categories["categories"]).to eq([{ "id" => "1" }])
    end

    it "forwards options as query parameters" do
      stub = stub_request(:get, "#{base_url}/v1/categories")
        .with(query: { "page" => "3" })
        .to_return(status: 200, body: { "categories" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      client.list_categories(page: 3)

      expect(stub).to have_been_requested
    end
  end
end
