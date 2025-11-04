class AuthorsController < ApplicationController
  before_action :set_author, only: [ :show, :update, :destroy ]



      include AdminAuthorize
     before_action :authorize_request, only: [ :destroy, :update, :create ]
  before_action :authorize_admin, only: [ :destroy, :update, :create ]
      def index
         if params[:query].present?
               @author = Author.where("name LIKE?", "%#{params[:query]}%")
         else
               @author = Author.all
         end
        render json: @author.as_json(
          only: [ :id, :name, :bio ]
        )
      end

      def show
              render json: @author.as_json(
            only: [ :id, :name, :bio ],
            include: { books: { only: [ :id, :title, :year_of_publication ] } }
              ), status: :ok
      end

      def create
          author =  Author.new(author_params)
            if author.save
            render json: author, status: :created
            else
              render json: author.errors, status: :unprocessable_entity
            end
      end

      def update
        if @author.update(author_params)
          render json: @author, status: :ok
        else
          render json: @author.errors, status: :unprocessable_entity

        end
      end

      def destroy
            if author.destroy
              render json: author, status: :no_content
            end
      end


      private
      def author_params
          params.require(:author).permit(:name, :bio)
      end

      private

      def set_author
        @author = Author.find(params[:id])
      end
end
