require 'swagger_helper'

RSpec.describe 'Sessions API', type: :request do
  path '/login' do
    post 'Log in a user' do
      tags 'Authentication'
      consumes 'application/json'
      produces 'application/json'

      parameter name: :credentials, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string }
        },
        required: %w[email password]
      }

      response '200', 'login successful' do
        let!(:user) { User.create!(name: 'Test User', email: 'test@example.com', password: 'password', password_confirmation: 'password') }
        let(:credentials) { { email: 'test@example.com', password: 'password' } }

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['token']).to be_present
          expect(data['user']['email']).to eq('test@example.com')
        end
      end

      response '401', 'invalid credentials' do
        let!(:user) { User.create!(name: 'Test User', email: 'test@example.com', password: 'password', password_confirmation: 'password') }
        let(:credentials) { { email: 'test@example.com', password: 'wrong' } }
        run_test!
      end
    end
  end

  path '/logout' do
    delete 'Log out a user' do
      tags 'Authentication'
      produces 'application/json'

      security [ bearerAuth: [] ]  # enables Authorization: Bearer <token> in Swagger UI

      response '200', 'logout successful' do
        let!(:user) { User.create!(name: 'Test User', email: 'test@example.com', password: 'password', password_confirmation: 'password') }
        let(:Authorization) do
          token = JWT.encode({ user_id: user.id, jti: SecureRandom.uuid, exp: 24.hours.from_now.to_i }, Rails.application.credentials.secret_key_base)
          "Bearer #{token}"
        end

        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['message']).to eq('Logged out successfully.')
        end
      end

      response '401', 'unauthorized' do
        let(:Authorization) { nil }
        run_test!
      end
    end
  end
end
