class Movement < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :kind, { expense: 0, income: 1 }

  validates :amount, numericality: { greater_than: 0 }
  validates :occurred_on, presence: true

  scope :in_month, ->(date) { where(occurred_on: date.all_month) }
end