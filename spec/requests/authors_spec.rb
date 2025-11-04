require 'swagger_helper'

RSpec.describe 'Authors API', type: :request do
  path '/authors' do
    get 'List all authors' do
      tags 'Authors'
      produces 'application/json'

      response '200', 'authors listed' do
        schema type: :array,
               items: {
                 type: :object,
                 properties: {
                   id: { type: :integer },
                   name: { type: :string },
                   bio: { type: :string }
                 },
                 required: ['id', 'name']
               }
        run_test!
      end
    end

    post 'Create an author' do
      tags 'Authors'
      consumes 'application/json'
      produces 'application/json'
      parameter name: :author, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          bio: { type: :string }
        },
        required: ['name']
      }

      response '201', 'author created' do
        let(:author) { { name: 'Chinua Achebe', bio: 'Nigerian novelist' } }
        run_test!
      end
    end
  end

  path '/authors/{id}' do
    parameter name: :id, in: :path, type: :integer

    get 'Show an author' do
      tags 'Authors'
      produces 'application/json'

      response '200', 'author found' do
        schema type: :object,
               properties: {
                 id: { type: :integer },
                 name: { type: :string },
                 bio: { type: :string }
               },
               required: ['id', 'name']
        let(:id) { Author.create(name: 'Test Author').id }
        run_test!
      end

      response '404', 'author not found' do
        let(:id) { 0 }
        run_test!
      end
    end

    put 'Update an author' do
      tags 'Authors'
      consumes 'application/json'
      parameter name: :author, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          bio: { type: :string }
        }
      }

      response '200', 'author updated' do
        let(:id) { Author.create(name: 'Old Name').id }
        let(:author) { { name: 'New Name' } }
        run_test!
      end
    end

    delete 'Delete an author' do
      tags 'Authors'

      response '204', 'author deleted' do
        let(:id) { Author.create(name: 'To Delete').id }
        run_test!
      end
    end
  end
end
