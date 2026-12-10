class Movement < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum :kind, { expense: 0, income: 1 }

  validates :amount, numericality: { greater_than: 0 }
  validates :occurred_on, presence: true

  before_validation :set_kind_from_category
  validate :category_belongs_to_user

  scope :recent, -> { order(occurred_on: :desc, created_at: :desc) }
  scope :in_month, ->(date) { where(occurred_on: date.all_month) }

  private

  def set_kind_from_category
    self.kind = category.kind if category
  end

  def category_belongs_to_user
    errors.add(:category, :invalid) if category && category.user_id != user_id
  end  
end