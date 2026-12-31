# frozen_string_literal: true

require "seller_ledger"
require "webmock/rspec"

RSpec.shared_context "client" do
  let(:token) { "test-token" }
  let(:base_url) { "https://api.sellerledger.com" }
  let(:client) { SellerLedger.new(token) }

  def json_headers
    { "Content-Type" => "application/json" }
  end

  def stub_json(method, path, status: 200, body: {}, headers: {})
    stub_request(method, "#{base_url}#{path}")
      .to_return(status: status, body: body.to_json, headers: json_headers.merge(headers))
  end

  def pagination_headers
    {
      "x-total" => "1",
      "x-total-pages" => "1",
      "x-per-page" => "25",
      "x-page" => "1",
      "x-next-page" => "0",
      "x-prev-page" => "0"
    }
  end
end

RSpec.configure do |config|
  config.include_context "client"

  config.expect_with :rspec do |c|
    c.syntax = :expect
  end

  config.order = :random
  Kernel.srand config.seed
end
