require 'rails_helper'

RSpec.describe 'Reviews API', type: :request do
  path '/books/{book_id}/reviews' do
    post 'Create a review for a book' do
      tags 'Reviews'
      consumes 'application/json'
      security [ bearerAuth: [] ]  # ensures JWT auth is used

      parameter name: :book_id, in: :path, type: :integer, description: 'ID of the book'
      parameter name: :review, in: :body, schema: {
        type: :object,
        properties: {
          review: {
            type: :object,
            properties: {
              rating: { type: :integer },
              comment: { type: :string }
            },
            required: ['rating', 'comment']
          }
        },
        required: ['review']
      }

      response '201', 'review created' do
        let(:user) { User.create!(name: 'Jane', email: 'jane@example.com', password: 'password', password_confirmation: 'password') }
        let(:book) { Book.create!(title: 'Test Book', year_of_publication: 2023, description: 'A sample book', isbn_no: '1234567890', author_id: Author.create!(name: 'John Doe').id) }

        let(:Authorization) { "Bearer #{JWT.encode({ user_id: user.id }, Rails.application.secret_key_base) }" }
        let(:book_id) { book.id }
        let(:review) { { review: { rating: 5, comment: 'Excellent book!' } } }

        run_test!
      end

      response '401', 'unauthorized' do
        let(:book_id) { 1 }
        let(:review) { { review: { rating: 3, comment: 'Good but not great.' } } }
        run_test!
      end

      response '422', 'validation failed' do
        let(:user) { User.create!(name: 'Jane', email: 'jane2@example.com', password: 'password', password_confirmation: 'password') }
        let(:Authorization) { "Bearer #{JWT.encode({ user_id: user.id }, Rails.application.secret_key_base) }" }
        let(:book_id) { Book.create!(title: 'Another Book', year_of_publication: 2024, description: 'test', isbn_no: '0987654321', author_id: Author.create!(name: 'Jane Doe').id).id }
        let(:review) { { review: { rating: nil, comment: '' } } }

        run_test!
      end
    end
  end
end
