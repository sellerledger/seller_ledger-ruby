# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Inventory do
  describe "#list_inventory_purchases" do
    it "requests the paginated purchases collection" do
      stub_request(:get, "#{base_url}/v1/inventory/purchases")
        .to_return(status: 200, body: { "purchases" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_inventory_purchases).to have_key("purchases")
    end
  end

  describe "#create_inventory_purchase" do
    it "posts the purchase params" do
      stub = stub_request(:post, "#{base_url}/v1/inventory/purchases")
        .with(body: { "description" => "Box of widgets" })
        .to_return(status: 200, body: { "id" => "p1" }.to_json, headers: json_headers)

      expect(client.create_inventory_purchase(description: "Box of widgets")).to eq("id" => "p1")
      expect(stub).to have_been_requested
    end
  end

  describe "#get_inventory_purchase" do
    it "requests a single purchase" do
      stub_json(:get, "/v1/inventory/purchases/p1", body: { "id" => "p1" })

      expect(client.get_inventory_purchase("p1")).to eq("id" => "p1")
    end

    it "validates the id" do
      expect { client.get_inventory_purchase(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#delete_inventory_purchase" do
    it "deletes a purchase" do
      stub = stub_json(:delete, "/v1/inventory/purchases/p1")

      client.delete_inventory_purchase("p1")

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.delete_inventory_purchase("") }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end
end
