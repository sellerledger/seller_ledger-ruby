# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Connections do
  describe "#list_connections" do
    it "requests the paginated connections collection" do
      stub_request(:get, "#{base_url}/v1/connections")
        .to_return(status: 200, body: { "connections" => [{ "id" => "1" }] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_connections["connections"]).to eq([{ "id" => "1" }])
    end
  end

  describe "#create_connection" do
    it "posts the connection params" do
      stub = stub_request(:post, "#{base_url}/v1/connections")
        .with(body: { "type" => "ebay" })
        .to_return(status: 200, body: { "id" => "abc" }.to_json, headers: json_headers)

      expect(client.create_connection(type: "ebay")).to eq("id" => "abc")
      expect(stub).to have_been_requested
    end
  end

  describe "#get_connection" do
    it "requests a single connection" do
      stub_json(:get, "/v1/connections/abc", body: { "id" => "abc" })

      expect(client.get_connection("abc")).to eq("id" => "abc")
    end

    it "validates the id" do
      expect { client.get_connection(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#delete_connection" do
    it "deletes a connection" do
      stub = stub_json(:delete, "/v1/connections/abc", body: { "id" => "abc" })

      client.delete_connection("abc")

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.delete_connection("") }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end
end
