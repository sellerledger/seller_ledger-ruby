# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Transactions do
  describe "#list_transactions" do
    it "requests the paginated transactions collection" do
      stub_request(:get, "#{base_url}/v1/transactions")
        .to_return(status: 200, body: { "transactions" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_transactions).to have_key("transactions")
    end
  end

  describe "#get_transaction" do
    it "requests a single transaction" do
      stub_json(:get, "/v1/transactions/t1", body: { "transaction" => {} })

      expect(client.get_transaction("t1")).to have_key("transaction")
    end

    it "validates the id" do
      expect { client.get_transaction(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#create_transaction" do
    it "posts the transaction params" do
      stub = stub_request(:post, "#{base_url}/v1/transactions")
        .with(body: { "amount" => 10 })
        .to_return(status: 200, body: { "transaction" => {} }.to_json, headers: json_headers)

      client.create_transaction(amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#update_transaction" do
    it "puts the transaction params" do
      stub = stub_request(:put, "#{base_url}/v1/transactions/t1")
        .with(body: { "amount" => 20 })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.update_transaction("t1", amount: 20)

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.update_transaction("", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#delete_transaction" do
    it "deletes a transaction" do
      stub = stub_json(:delete, "/v1/transactions/t1")

      client.delete_transaction("t1")

      expect(stub).to have_been_requested
    end

    it "validates the id" do
      expect { client.delete_transaction(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end
end
