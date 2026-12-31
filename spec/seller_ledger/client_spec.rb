# frozen_string_literal: true

RSpec.describe SellerLedger::Client do
  describe "authentication" do
    it "sends the api token as a token Authorization header" do
      stub = stub_request(:get, "#{base_url}/v1/business")
        .with(headers: { "Authorization" => "token #{token}" })
        .to_return(status: 200, body: "{}", headers: json_headers)

      client.get_business

      expect(stub).to have_been_requested
    end
  end

  describe "verbs" do
    it "returns the parsed body from a GET" do
      stub_json(:get, "/v1/business", body: { "name" => "Acme" })

      expect(client.get_business).to eq("name" => "Acme")
    end

    it "encodes the body as JSON on a POST" do
      stub = stub_request(:post, "#{base_url}/v1/connections")
        .with(body: { "type" => "ebay" }, headers: { "Content-Type" => "application/json" })
        .to_return(status: 200, body: { "id" => "abc" }.to_json, headers: json_headers)

      expect(client.create_connection(type: "ebay")).to eq("id" => "abc")
      expect(stub).to have_been_requested
    end
  end

  describe "error handling" do
    it "raises Unauthenticated on a 401" do
      stub_json(:get, "/v1/business", status: 401)

      expect { client.get_business }.to raise_error(SellerLedger::Errors::Unauthenticated)
    end

    it "raises Generic when the response body carries an error" do
      stub_json(:get, "/v1/business", body: { "error" => "boom" })

      expect { client.get_business }.to raise_error(SellerLedger::Errors::Generic, "boom")
    end

    it "does not raise when the error is blank" do
      stub_json(:get, "/v1/business", body: { "error" => "", "name" => "Acme" })

      expect(client.get_business).to eq("error" => "", "name" => "Acme")
    end
  end

  describe "pagination" do
    it "merges the pagination headers with the results" do
      stub_request(:get, "#{base_url}/v1/accounts")
        .to_return(
          status: 200,
          body: { "accounts" => [{ "id" => "1" }] }.to_json,
          headers: json_headers.merge(
            "x-total" => "10",
            "x-total-pages" => "2",
            "x-per-page" => "5",
            "x-page" => "1",
            "x-next-page" => "2",
            "x-prev-page" => "0"
          )
        )

      expect(client.list_accounts).to eq(
        "total" => 10,
        "total_pages" => 2,
        "per_page" => 5,
        "page_number" => 1,
        "next_page_number" => 2,
        "prev_page_number" => 0,
        "accounts" => [{ "id" => "1" }]
      )
    end

    it "forwards query parameters" do
      stub = stub_request(:get, "#{base_url}/v1/accounts")
        .with(query: { "page" => "2", "per_page" => "50" })
        .to_return(status: 200, body: { "accounts" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      client.list_accounts(page: 2, per_page: 50)

      expect(stub).to have_been_requested
    end
  end

  describe "parameter validation" do
    it "raises ValueError when a required id is nil" do
      expect { client.get_account(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end

    it "raises ValueError when a required id is blank" do
      expect { client.get_account("") }.to raise_error(SellerLedger::Errors::ValueError)
    end

    it "uses a friendly message" do
      expect { client.get_account(nil) }
        .to raise_error(SellerLedger::Errors::ValueError, "Method parameter cannot be nil or an empty string")
    end
  end
end
