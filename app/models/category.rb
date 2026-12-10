class Category < ApplicationRecord
  belongs_to :user
  has_many :movements, dependent: :restrict_with_error

  enum :kind, { expense: 0, income: 1 }

  validates :name, presence: true, uniqueness: { scope: [:user_id, :kind] }
end