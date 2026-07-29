Rails.application.routes.draw do
  resources :users
  resources :white_lists

  # /white_lists/:id/safety_redirect_url/:id/detail
  # resources :white_lists do
  #   resources :safety_redirect_url
  #   member do
  #     get 'detail'
  #   end
  # end
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  get '/users-crm/summary' => 'users#summary'
  get '/users-crm/summary/:id' => 'users#reschedule_summary'
  get '/safety_redirect_url/:id' => 'safety_redirect_url#show'
  get '/redirect' => 'redirect#show'
  delete '/safety_redirect_url/:id' => 'safety_redirect_url#destroy'
end
