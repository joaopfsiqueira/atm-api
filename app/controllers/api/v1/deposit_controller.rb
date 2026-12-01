module Api
  module V1
    class DepositController < BaseController
        def create
          if params[:ammount].present?
            @bank_account.balance += deposit_amount
            render json: {
              message: "Deposit successful"
            }
          else
            render json: {
              message: "Deposit failed"
            }
          end
        end
    end
  end
end
