class Book < ApplicationRecord
  belongs_to :author
  has_many :reviews, dependent: :destroy

  validates :title, presence: true, length: { minimum: 2, maximum: 150 }
  validates :description, length: { maximum: 1000 }, allow_blank: true
  validates :year_of_publication, presence: true
  validates :isbn_no, presence: true

   scope :search, ->(query) {
    where("title LIKE :q", q: "%#{query}%")
  }
end
