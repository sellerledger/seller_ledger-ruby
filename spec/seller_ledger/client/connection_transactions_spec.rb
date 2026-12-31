# frozen_string_literal: true

RSpec.describe SellerLedger::Client::ConnectionTransactions do
  let(:connection_id) { "conn-1" }

  describe "orders" do
    describe "#list_orders" do
      it "requests the connection's paginated orders" do
        stub_request(:get, "#{base_url}/v1/connections/#{connection_id}/orders")
          .to_return(status: 200, body: { "transactions" => [] }.to_json, headers: json_headers.merge(pagination_headers))

        expect(client.list_orders(connection_id)).to have_key("transactions")
      end

      it "validates the connection id" do
        expect { client.list_orders(nil) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#create_order" do
      it "posts the order params" do
        stub = stub_request(:post, "#{base_url}/v1/connections/#{connection_id}/orders")
          .with(body: { "total_amount" => 10 })
          .to_return(status: 200, body: { "transaction" => {} }.to_json, headers: json_headers)

        client.create_order(connection_id, total_amount: 10)

        expect(stub).to have_been_requested
      end

      it "validates the connection id" do
        expect { client.create_order(nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#update_order" do
      it "puts the order params" do
        stub = stub_request(:put, "#{base_url}/v1/connections/#{connection_id}/orders/txn-1")
          .with(body: { "description" => "x" })
          .to_return(status: 200, body: "{}", headers: json_headers)

        client.update_order(connection_id, "txn-1", description: "x")

        expect(stub).to have_been_requested
      end

      it "validates both ids" do
        expect { client.update_order(connection_id, nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
        expect { client.update_order("", "txn-1", {}) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#get_order" do
      it "requests a single order" do
        stub_json(:get, "/v1/connections/#{connection_id}/orders/txn-1", body: { "transaction" => {} })

        expect(client.get_order(connection_id, "txn-1")).to have_key("transaction")
      end

      it "validates both ids" do
        expect { client.get_order(connection_id, nil) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#delete_order" do
      it "deletes an order" do
        stub = stub_json(:delete, "/v1/connections/#{connection_id}/orders/txn-1")

        client.delete_order(connection_id, "txn-1")

        expect(stub).to have_been_requested
      end

      it "validates both ids" do
        expect { client.delete_order("", "txn-1") }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end
  end

  describe "refunds" do
    describe "#list_refunds" do
      it "requests the connection's paginated refunds" do
        stub_request(:get, "#{base_url}/v1/connections/#{connection_id}/refunds")
          .to_return(status: 200, body: { "transactions" => [] }.to_json, headers: json_headers.merge(pagination_headers))

        expect(client.list_refunds(connection_id)).to have_key("transactions")
      end

      it "validates the connection id" do
        expect { client.list_refunds(nil) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#create_refund" do
      it "posts the refund params" do
        stub = stub_request(:post, "#{base_url}/v1/connections/#{connection_id}/refunds")
          .with(body: { "total_amount" => 5 })
          .to_return(status: 200, body: "{}", headers: json_headers)

        client.create_refund(connection_id, total_amount: 5)

        expect(stub).to have_been_requested
      end

      it "validates the connection id" do
        expect { client.create_refund(nil, {}) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#update_refund" do
      it "puts the refund params" do
        stub = stub_request(:put, "#{base_url}/v1/connections/#{connection_id}/refunds/txn-1")
          .to_return(status: 200, body: "{}", headers: json_headers)

        client.update_refund(connection_id, "txn-1", description: "x")

        expect(stub).to have_been_requested
      end

      it "validates both ids" do
        expect { client.update_refund(connection_id, "", {}) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#get_refund" do
      it "requests a single refund" do
        stub_json(:get, "/v1/connections/#{connection_id}/refunds/txn-1", body: { "transaction" => {} })

        expect(client.get_refund(connection_id, "txn-1")).to have_key("transaction")
      end

      it "validates both ids" do
        expect { client.get_refund(nil, "txn-1") }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end

    describe "#delete_refund" do
      it "deletes a refund" do
        stub = stub_json(:delete, "/v1/connections/#{connection_id}/refunds/txn-1")

        client.delete_refund(connection_id, "txn-1")

        expect(stub).to have_been_requested
      end

      it "validates both ids" do
        expect { client.delete_refund(connection_id, nil) }.to raise_error(SellerLedger::Errors::ValueError)
      end
    end
  end
end
