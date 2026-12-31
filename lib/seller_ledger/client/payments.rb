# frozen_string_literal: true

module SellerLedger
  class Client
    module Payments
      def list_payments(connection_id, params = {})
        validate(connection_id)
        paginated_request(
          "/v1/connections/#{connection_id}/payments",
          params,
          "payments"
        )
      end

      def create_payment(connection_id, params)
        validate(connection_id)
        post("/v1/connections/#{connection_id}/payments", params)
      end

      def update_payment(connection_id, payment_id, params)
        validate(connection_id)
        validate(payment_id)
        put("/v1/connections/#{connection_id}/payments/#{payment_id}", params)
      end

      def get_payment(connection_id, payment_id)
        validate(connection_id)
        validate(payment_id)
        get("/v1/connections/#{connection_id}/payments/#{payment_id}")
      end

      def delete_payment(connection_id, payment_id)
        validate(connection_id)
        validate(payment_id)
        delete("/v1/connections/#{connection_id}/payments/#{payment_id}")
      end

      def list_payment_refunds(connection_id, payment_id, params = {})
        validate(connection_id)
        validate(payment_id)
        get("/v1/connections/#{connection_id}/payments/#{payment_id}/refunds", params)
      end

      def create_payment_refund(connection_id, payment_id, params)
        validate(connection_id)
        validate(payment_id)
        post("/v1/connections/#{connection_id}/payments/#{payment_id}/refunds", params)
      end

      def update_payment_refund(connection_id, payment_id, refund_id, params)
        validate(connection_id)
        validate(payment_id)
        validate(refund_id)
        put("/v1/connections/#{connection_id}/payments/#{payment_id}/refunds/#{refund_id}", params)
      end

      def get_payment_refund(connection_id, payment_id, refund_id)
        validate(connection_id)
        validate(payment_id)
        validate(refund_id)
        get("/v1/connections/#{connection_id}/payments/#{payment_id}/refunds/#{refund_id}")
      end

      def delete_payment_refund(connection_id, payment_id, refund_id)
        validate(connection_id)
        validate(payment_id)
        validate(refund_id)
        delete("/v1/connections/#{connection_id}/payments/#{payment_id}/refunds/#{refund_id}")
      end
    end
  end
end
