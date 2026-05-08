class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :attendances, dependent: :destroy
  has_many :tasks, dependent: :destroy

  enum :role, { intern: 0, admin: 1 }
end
