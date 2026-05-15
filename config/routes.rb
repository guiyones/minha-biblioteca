Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :books do
        resources :notes, only: [ :create ]
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
