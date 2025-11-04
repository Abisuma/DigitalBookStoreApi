class ReviewsController < ApplicationController
  include FindRecord
  before_action :authorize_request, only: [ :create ]
      # include AdminAuthorize
      # before_action :authorize_admin, only: [ :destroy ]

      def create
        @book = Book.find(params[:book_id])

        review = @book.reviews.build(review_params.merge(user: @current_user))

          if review.save
            render json: review, status: :created
          else
            render json: { errors: review.errors.full_messages }, status: :unprocessable_entity
          end
      end

      private
      def review_params
          params.require(:review).permit(:rating, :comment)
      end
end
