module Api
  module V1
    class DepositController < BaseController
        def create
          if params[:amount].present?
            deposit_amount = params[:amount].to_f
            if deposit_amount.is_a?(Numeric)
              render json: {
                message: "Invalid deposit amount #{deposit_amount}. Please provide a valid numeric value."
              }
            else
              @bank_account.balance += deposit_amount
              @bank_account.save
              render json: {
                message: "Deposit successful"
              }
            end
          else
            render json: {
              message: "Deposit failed"
            }
          end
        end
    end
  end
end
