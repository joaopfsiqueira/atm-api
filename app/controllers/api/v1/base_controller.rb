module Api
  module V1
    class BaseController < ApplicationController
        before_action :find_bank_account

    private

      def find_bank_account
        @bank_account = BankAccount.find_by_account_number(params[:account_number])
        if @bank_account
          render json: { balance: @bank_account.balance }, status: :ok
        else
          render json: { error: "Bank account not found" }, status: :not_found
        end
      end
    end
  end
end
