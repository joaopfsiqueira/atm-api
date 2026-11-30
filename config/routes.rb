Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  # GET /api/v1/balance
  # POST /api/v1/balance
  namespace :api do
    namespace :v1 do
        get "balance", to: "balance#show"
        post "balance", to: "balance#create"
        post "withdraw", to: "balance#withdraw"
        post "deposit", to: "deposit#create"
    end
  end
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
