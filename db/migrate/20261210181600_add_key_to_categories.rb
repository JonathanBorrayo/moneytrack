class AddKeyToCategories < ActiveRecord::Migration[8.1]
  def change
    add_column :categories, :key, :string
  end
end
