# frozen_string_literal: true

RSpec.describe SellerLedger::Client::Accounts do
  describe "#list_accounts" do
    it "requests the paginated accounts collection" do
      stub_request(:get, "#{base_url}/v1/accounts")
        .to_return(status: 200, body: { "accounts" => [{ "id" => "1" }] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_accounts["accounts"]).to eq([{ "id" => "1" }])
    end
  end

  describe "#get_account" do
    it "requests a single account" do
      stub_json(:get, "/v1/accounts/abc", body: { "id" => "abc" })

      expect(client.get_account("abc")).to eq("id" => "abc")
    end

    it "validates the id" do
      expect { client.get_account(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#list_account_transactions" do
    it "requests the account's transactions" do
      stub_request(:get, "#{base_url}/v1/accounts/abc/transactions")
        .to_return(status: 200, body: { "transactions" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_account_transactions("abc")).to have_key("transactions")
    end

    it "validates the id" do
      expect { client.list_account_transactions("") }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end

  describe "#list_account_entries" do
    it "requests the account's entries" do
      stub_request(:get, "#{base_url}/v1/accounts/abc/entries")
        .to_return(status: 200, body: { "entries" => [] }.to_json, headers: json_headers.merge(pagination_headers))

      expect(client.list_account_entries("abc")).to have_key("entries")
    end

    it "validates the id" do
      expect { client.list_account_entries(nil) }.to raise_error(SellerLedger::Errors::ValueError)
    end
  end
end
