# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Payouts do
  describe "#list_payouts" do
    it "requests the payouts" do
      stub_request(:get, "#{base_url}/v1/connections/conn-1/payouts")
        .with(query: { "page" => "2" })
        .to_return(status: 200, body: { "payouts" => [{ "transaction_id" => "a" }] }.to_json,
          headers: json_headers.merge(pagination_headers))

      result = client.list_payouts("conn-1", page: 2)

      expect(result["payouts"]).to eq([{ "transaction_id" => "a" }])
      expect(result["total"]).to eq(1)
    end
  end

  describe "#create_payout" do
    it "posts the params" do
      stub = stub_request(:post, "#{base_url}/v1/connections/conn-1/payouts")
        .with(body: { "amount" => 10 })
        .to_return(status: 201, body: "{}", headers: json_headers)

      client.create_payout("conn-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#update_payout" do
    it "puts the params" do
      stub = stub_request(:put, "#{base_url}/v1/connections/conn-1/payouts/po-1")
        .with(body: { "amount" => 10 })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.update_payout("conn-1", "po-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#get_payout" do
    it "sends a get for the payout" do
      stub = stub_json(:get, "/v1/connections/conn-1/payouts/po-1")

      client.get_payout("conn-1", "po-1")

      expect(stub).to have_been_requested
    end
  end

  describe "#delete_payout" do
    it "sends a delete for the payout" do
      stub = stub_json(:delete, "/v1/connections/conn-1/payouts/po-1")

      client.delete_payout("conn-1", "po-1")

      expect(stub).to have_been_requested
    end
  end

  it "refuses a blank id for payouts" do
    expect { client.list_payouts(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.create_payout(nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payout(nil, "po-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payout(nil, "po-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payout(nil, "po-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payout("conn-1", "", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payout("conn-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payout("conn-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
  end
end
