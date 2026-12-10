class CreateMovements < ActiveRecord::Migration[8.1]
  def change
    create_table :movements do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.integer :kind, null: false, default: 0
      t.date :occurred_on, null: false
      t.string :note

      t.timestamps
    end
  end
end
