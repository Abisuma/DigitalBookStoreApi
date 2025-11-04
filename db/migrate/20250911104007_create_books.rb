class CreateBooks < ActiveRecord::Migration[8.0]
  def change
    create_table :books do |t|
      t.string :title
      t.string :isbn_no
      t.integer :year_of_publication
      t.references :author, null: false, foreign_key: true

      t.timestamps
    end
  end
end
