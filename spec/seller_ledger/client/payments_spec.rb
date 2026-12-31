# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Payments do
  describe "#list_payments" do
    it "requests the payments" do
      stub_request(:get, "#{base_url}/v1/connections/conn-1/payments")
        .with(query: { "page" => "2" })
        .to_return(status: 200, body: { "payments" => [{ "transaction_id" => "a" }] }.to_json,
          headers: json_headers.merge(pagination_headers))

      result = client.list_payments("conn-1", page: 2)

      expect(result["payments"]).to eq([{ "transaction_id" => "a" }])
      expect(result["total"]).to eq(1)
    end
  end

  describe "#create_payment" do
    it "posts the params" do
      stub = stub_request(:post, "#{base_url}/v1/connections/conn-1/payments")
        .with(body: { "amount" => 10 })
        .to_return(status: 201, body: "{}", headers: json_headers)

      client.create_payment("conn-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#update_payment" do
    it "puts the params" do
      stub = stub_request(:put, "#{base_url}/v1/connections/conn-1/payments/pay-1")
        .with(body: { "amount" => 10 })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.update_payment("conn-1", "pay-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#get_payment" do
    it "sends a get for the payment" do
      stub = stub_json(:get, "/v1/connections/conn-1/payments/pay-1")

      client.get_payment("conn-1", "pay-1")

      expect(stub).to have_been_requested
    end
  end

  describe "#delete_payment" do
    it "sends a delete for the payment" do
      stub = stub_json(:delete, "/v1/connections/conn-1/payments/pay-1")

      client.delete_payment("conn-1", "pay-1")

      expect(stub).to have_been_requested
    end
  end

  it "refuses a blank id for payments" do
    expect { client.list_payments(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.create_payment(nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payment(nil, "pay-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payment(nil, "pay-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payment(nil, "pay-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payment("conn-1", "", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payment("conn-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payment("conn-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
  end

  describe "#list_payment_refunds" do
    it "requests the payment refunds" do
      stub_request(:get, "#{base_url}/v1/connections/conn-1/payments/pay-1/refunds")
        .with(query: { "page" => "2" })
        .to_return(status: 200, body: { "refunds" => [{ "transaction_id" => "a" }] }.to_json,
          headers: json_headers)

      result = client.list_payment_refunds("conn-1", "pay-1", page: 2)

      expect(result["refunds"]).to eq([{ "transaction_id" => "a" }])
    end
  end

  describe "#create_payment_refund" do
    it "posts the params" do
      stub = stub_request(:post, "#{base_url}/v1/connections/conn-1/payments/pay-1/refunds")
        .with(body: { "amount" => 10 })
        .to_return(status: 201, body: "{}", headers: json_headers)

      client.create_payment_refund("conn-1", "pay-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#update_payment_refund" do
    it "puts the params" do
      stub = stub_request(:put, "#{base_url}/v1/connections/conn-1/payments/pay-1/refunds/re-1")
        .with(body: { "amount" => 10 })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.update_payment_refund("conn-1", "pay-1", "re-1", amount: 10)

      expect(stub).to have_been_requested
    end
  end

  describe "#get_payment_refund" do
    it "sends a get for the payment refund" do
      stub = stub_json(:get, "/v1/connections/conn-1/payments/pay-1/refunds/re-1")

      client.get_payment_refund("conn-1", "pay-1", "re-1")

      expect(stub).to have_been_requested
    end
  end

  describe "#delete_payment_refund" do
    it "sends a delete for the payment refund" do
      stub = stub_json(:delete, "/v1/connections/conn-1/payments/pay-1/refunds/re-1")

      client.delete_payment_refund("conn-1", "pay-1", "re-1")

      expect(stub).to have_been_requested
    end
  end

  it "refuses a blank id for payment refunds" do
    expect { client.list_payment_refunds(nil, "pay-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.create_payment_refund(nil, "pay-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payment_refund(nil, "pay-1", "re-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payment_refund(nil, "pay-1", "re-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payment_refund(nil, "pay-1", "re-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.list_payment_refunds("conn-1", nil) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.create_payment_refund("conn-1", nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payment_refund("conn-1", nil, "re-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payment_refund("conn-1", nil, "re-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payment_refund("conn-1", nil, "re-1") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.update_payment_refund("conn-1", "pay-1", "", {}) }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.get_payment_refund("conn-1", "pay-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
    expect { client.delete_payment_refund("conn-1", "pay-1", "") }.to raise_error(SellerLedger::Errors::ValueError)
  end
end
