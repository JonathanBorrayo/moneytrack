class Budget < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true

  before_validation { self.month = month&.beginning_of_month }

  validates :amount, numericality: { greater_than: 0 }
  validates :month, presence: true
  validates :category_id, uniqueness: { scope: [ :user_id, :month ] }
  validate :category_is_own_expense

  scope :for_month, ->(date) { where(month: date.beginning_of_month) }

  def spent
    movements = user.movements.expense.in_month(month)
    movements = movements.where(category_id: category_id) if category_id
    movements.sum(:amount)
  end

  def remaining
    amount - spent
  end

  def percent
    (spent / amount * 100).round
  end

  private

  def category_is_own_expense
    return if category.nil?
    errors.add(:category, :invalid) unless category.user_id == user_id && category.expense?
  end
end
