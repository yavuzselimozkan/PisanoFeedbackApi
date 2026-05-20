require 'swagger_helper'

RSpec.describe 'Feedbacks API', type: :request do
  path '/feedbacks' do
    # GET Endpoint Dokümantasyonu
    get 'Listeleme ve Filtreleme' do
      tags 'Feedbacks'
      produces 'application/json'
      parameter name: :status, in: :query, type: :string, required: false, description: 'new, reviewed, archived'
      parameter name: :channel, in: :query, type: :string, required: false, description: 'web, mobile, email, sms'
      parameter name: :rating, in: :query, type: :integer, required: false, description: '1-5 arası'

      response '200', 'feedbacks found' do
        run_test!
      end
    end

    # POST Endpoint Dokümantasyonu
    post 'Yeni Feedback Oluşturma' do
      tags 'Feedbacks'
      consumes 'application/json'
      parameter name: :feedback, in: :body, schema: {
        type: :object,
        properties: {
          customer_name: { type: :string, example: 'Yavuz Selim Özkan' },
          email: { type: :string, example: 'yavuz@example.com' },
          channel: { type: :string, example: 'web' },
          rating: { type: :integer, example: 5 },
          comment: { type: :string, example: 'Harika bir platform, çok beğendim.' },
          status: { type: :string, example: 'new' }
        },
        required: [ 'customer_name', 'channel', 'rating', 'comment' ]
      }

      response '201', 'feedback created' do
        run_test!
      end

      response '422', 'invalid request' do
        run_test!
      end
    end
  end

  path '/feedbacks/{id}' do
    parameter name: 'id', in: :path, type: :string, description: 'Feedback Id'

    # DETAY GETİRME
    get 'Feedback Detayı Getirme' do
      tags 'Feedbacks'
      produces 'application/json'

      response '200', 'feedback found' do
        run_test!
      end

      response '404', 'feedback not found' do
        run_test!
      end
    end

    # GÜNCELLEME
    patch 'Feedback Güncelleme' do
      tags 'Feedbacks'
      consumes 'application/json'
      parameter name: :feedback, in: :body, schema: {
        type: :object,
        properties: {
          customer_name: { type: :string, example: 'Yavuz Selim Özkan' },
          email: { type: :string, example: 'yavuz@example.com' },
          channel: { type: :string, example: 'web' },
          rating: { type: :integer, example: 5 },
          comment: { type: :string, example: 'Harika bir platform, çok beğendim.' },
          status: { type: :string, example: 'reviewed' }
        }
      }

      response '200', 'feedback updated' do
        run_test!
      end

      response '404', 'feedback not found' do
        run_test!
      end

      response '422', 'invalid request' do
        run_test!
      end
    end

    # SİLME
    delete 'Feedback Silme' do
      tags 'Feedbacks'

      response '204', 'feedback deleted' do
        run_test!
      end

      response '404', 'feedback not found' do
        run_test!
      end
    end
  end
end
