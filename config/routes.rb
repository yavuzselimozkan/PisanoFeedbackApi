Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  resources :feedbacks, only: [ :index, :show, :create, :update, :destroy ]
end
