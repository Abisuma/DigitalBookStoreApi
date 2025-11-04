class BooksController < ApplicationController
  before_action :set_book, only: [ :show, :update, :destroy ]
      include AdminAuthorize
    before_action :authorize_request, only: [ :create, :update, :destroy ]

      before_action :authorize_admin, only: [ :destroy, :update, :create ]

      def index
           if params[:query].present?
               books = Book.where("title LIKE?", "%#{params[:query]}%")
           else
              books = Book.all
           end
           render json: books.as_json(
             only: [ :title, :year_of_publication,  :isbn_no, :author_id, :description ]
           ), status: :ok
      end

      def show
              render json: @book.as_json(
            only: [  :title, :year_of_publication,  :isbn_no, :author_id, :description ]
              ), status: :ok
      end

      def create
         @book = Book.new(book_params)
            if @book.save
            render json: @book, status: :created
            else
              render json: @book.errors, status: :unprocessable_entity
            end
      end

      def update
        if @book.update(book_params)
          render json: @book, status: :ok
        else
          render json: @book.errors, status: :unprocessable_entity

        end
      end

      def destroy
            if @book.destroy
              render json: @book, status: :no_content
            end
      end


      private
      def book_params
          params.require(:book).permit(:title, :year_of_publication, :description, :isbn_no, :author_id)
      end

      private
      def set_book
        @book = Book.find(params[:id])
      end
end
