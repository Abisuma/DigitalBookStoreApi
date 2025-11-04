require 'swagger_helper'

RSpec.describe 'Books API', type: :request do
  path '/books' do
    get 'List all books' do
      tags 'Books'
      produces 'application/json'

      response '200', 'books listed' do
        schema type: :array,
               items: {
                 type: :object,
                 properties: {
                   id: { type: :integer },
                   title: { type: :string },
                   year_of_publication: { type: :integer },
                   description: { type: :string },
                   isbn_no: { type: :string },
                   author_id: { type: :integer }
                 },
                 required: ['id', 'title', 'author_id', 'year_of_publication']
               }
        run_test!
      end
    end

    post 'Create a book' do
      tags 'Books'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :book, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string },
          year_of_publication: { type: :integer },
          description: { type: :string },
          isbn_no: { type: :string },
          author_id: { type: :integer }
        },
        required: ['title', 'author_id', 'year_of_publication', 'isbn_no']
      }

      response '201', 'book created' do
        let(:author) { Author.create!(name: 'Chinua Achebe', bio: 'Nigerian novelist') }
        let(:book) do
          {
            title: 'Things Fall Apart',
            year_of_publication: 1958,
            description: 'A classic novel',
            isbn_no: '1234567890',
            author_id: author.id
          }
        end
        run_test!
      end
    end
  end

  path '/books/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Show a book' do
      tags 'Books'
      produces 'application/json'

      response '200', 'book found' do
        schema type: :object,
               properties: {
                 id: { type: :integer },
                 title: { type: :string },
                 year_of_publication: { type: :integer },
                 description: { type: :string },
                 isbn_no: { type: :string },
                 author_id: { type: :integer }
               },
               required: ['id', 'title', 'author_id', 'year_of_publication',  'isbn_no']
        let(:id) do
          Book.create!(
            title: 'Test Book',
            year_of_publication: 2020,
            description: 'Test desc',
            isbn_no: '9876543210',
            author: Author.create!(name: 'Author X')
          ).id
        end
        run_test!
      end

      response '404', 'book not found' do
        let(:id) { 0 }
        run_test!
      end
    end

    put 'Update a book' do
      tags 'Books'
      consumes 'application/json'
      parameter name: :book, in: :body, schema: {
        type: :object,
        properties: {
          title: { type: :string },
          description: { type: :string }
        }
      }

      response '200', 'book updated' do
        let(:id) do
          Book.create!(
            title: 'Old Title',
            author: Author.create!(name: 'Author Y')
          ).id
        end
        let(:book) { { title: 'New Title' } }
        run_test!
      end
    end

    delete 'Delete a book' do
      tags 'Books'

      response '204', 'book deleted' do
        let(:id) do
          Book.create!(
            title: 'To Delete',
            author: Author.create!(name: 'Author Z')
          ).id
        end
        run_test!
      end
    end
  end
end
