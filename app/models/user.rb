class User < ApplicationRecord
  has_secure_password
  has_many :reviews, dependent: :destroy

   validates :name, presence: true, length: { minimum: 2, maximum: 50 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: :password_digest_changed?

    def admin?
      role == "admin"
    end
end
