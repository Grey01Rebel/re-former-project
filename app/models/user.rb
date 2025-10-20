class User < ApplicationRecord
  validates :username,presence: true, uniqueness: true
  validates :email,presence: true, uniqueness: true, format: { with: /\A[^@]+@[^@]+\z/, message: "Enter valid email" }
  validates :password, presence: true, length: { minimum: 8, maximum: 20 }
end
