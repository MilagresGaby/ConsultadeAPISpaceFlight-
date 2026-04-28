Rails.application.routes.draw do

  namespace :api do
    namespace :v1 do

      resources :articles do
        collection do
          post :sync
        end
      end

      resources :blogs do
        collection do
          post :sync
        end
      end

    end
  end

  get "/up", to: "rails/health#show"

end