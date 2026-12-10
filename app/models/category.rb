class Category < ApplicationRecord
  belongs_to :user
  has_many :movements, dependent: :restrict_with_error
  has_many :budgets, dependent: :destroy

  enum :kind, { expense: 0, income: 1 }

  validates :name, presence: true, uniqueness: { scope: [ :user_id, :kind ] }

  def display_name
    key.present? ? I18n.t("default_categories.#{kind}.#{key}") : name
  end
end
