# frozen_string_literal: true

RSpec.describe SellerLedger::Client::MileageTransactions do
  describe "#list_mileage_expenses" do
    it "requests the paginated mileage expenses collection" do
      stub_request(:get, "#{base_url}/v1/mileage_expenses")
        .to_return(status: 200, body: { "mileage_expenses" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_mileage_expenses).to have_key("mileage_expenses")
    end
  end

  describe "#create_mileage_expense" do
    it "posts the expense params" do
      stub = stub_request(:post, "#{base_url}/v1/mileage_expenses")
        .with(body: { "miles" => 12 })
        .to_return(status: 200, body: { "id" => "m1" }.to_json, headers: json_headers)

      expect(client.create_mileage_expense(miles: 12)).to eq("id" => "m1")
      expect(stub).to have_been_requested
    end
  end

  describe "#update_mileage_expense" do
    it "puts the expense params" do
      stub = stub_request(:put, "#{base_url}/v1/mileage_expenses/m1")
        .with(body: { "miles" => 20 })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.update_mileage_expense("m1", miles: 20)

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.update_mileage_expense(nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#get_mileage_expense" do
    it "requests a single expense" do
      stub_json(:get, "/v1/mileage_expenses/m1", body: { "id" => "m1" })

      expect(client.get_mileage_expense("m1")).to eq("id" => "m1")
    end

    it "validates the id" do
      expect { client.get_mileage_expense("") }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#delete_mileage_expense" do
    it "deletes an expense" do
      stub = stub_json(:delete, "/v1/mileage_expenses/m1")

      client.delete_mileage_expense("m1")

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.delete_mileage_expense(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end
end
