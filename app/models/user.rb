class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :categories, dependent: :destroy
  has_many :movements, dependent: :destroy

  validates :name, presence: true

  after_create :create_default_categories

  private

  def create_default_categories
    I18n.t("default_categories").each do |kind, names|
      names.each { |name| categories.create!(name: name, kind: kind) }
    end
  end
end