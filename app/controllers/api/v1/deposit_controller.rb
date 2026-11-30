module Api
  module V1
    class DepositController < BaseController
      def create
        @deposit = BankAccount.create(params[:account_number], params[:amount])
        if @deposit
          render json: { deposit: "Deposit successful" }, status: :ok
        else
          render json: { error: "Bank account not found" }, status: :not_found
        end
      end
    end
  end
end
