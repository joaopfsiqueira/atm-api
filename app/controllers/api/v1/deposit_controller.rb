module Api
  module V1
    class DepositController < BaseController
        def create
          if params[:ammount].present?
            deposit_amount = params[:ammount].to_f
            if deposit_amount typeof != Numeric || deposit_amount <= 0
              render json: {
                message: "Invalid deposit amount"
              }
            else
              @bank_account.balance += deposit_amount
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
