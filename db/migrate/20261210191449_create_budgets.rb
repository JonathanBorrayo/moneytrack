class CreateBudgets < ActiveRecord::Migration[8.1]
  def change
    create_table :budgets do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: true, foreign_key: true
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.date :month, null: false

      t.timestamps
    end
    add_index :budgets, [ :user_id, :category_id, :month ], unique: true, nulls_not_distinct: true
  end
end
