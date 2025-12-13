Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :jobs do
        resources :applies
      end
      resources :companies do
        delete "mark_deleted"
        resources :jobs do
          resources :applies
        end
      end
      resources :geeks do
        resources :applies
      end
      resources :applies
    end
  end

  match "*path", to: "application#catch_404", via: :all
end