class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :movements, dependent: :destroy
  has_many :movements, dependent: :destroy
  has_many :budgets, dependent: :destroy
  has_many :categories, dependent: :destroy
  has_many :categories, dependent: :destroy

  validates :name, presence: true

  after_create :create_default_categories

  private

  def create_default_categories
    I18n.t("default_categories").each do |kind, items|
      items.each do |key, name|
        categories.create!(kind: kind, key: key, name: name)
      end
    end
  end
end