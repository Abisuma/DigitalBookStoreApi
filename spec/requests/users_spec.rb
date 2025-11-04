require 'rails_helper'

RSpec.describe 'Authentication API', type: :request do
  path '/signup' do
    post 'Sign up a new user' do
      tags 'Authentication'
      consumes 'application/json'
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          email: { type: :string },
          password: { type: :string },
          password_confirmation: { type: :string }
        },
        required: ['name', 'email', 'password', 'password_confirmation']
      }

      response '201', 'user created' do
        let(:user) do
          {
            name: 'John',
            email: 'john@example.com',
            password: 'password',
            password_confirmation: 'password'
          }
        end
        run_test!
      end
    end
  end

  path '/login' do
    post 'Log in a user' do
      tags 'Authentication'
      consumes 'application/json'
      parameter name: :credentials, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string }
        },
        required: ['email', 'password']
      }

      response '200', 'login successful' do
        let(:credentials) { { email: 'john@example.com', password: 'password' } }
        run_test!
      end

      response '401', 'invalid credentials' do
        let(:credentials) { { email: 'john@example.com', password: 'wrong' } }
        run_test!
      end
    end
  end
end
