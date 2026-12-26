class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.string :name, null: false
      t.string :image_path, null: false

      t.timestamps
    end
    add_index :characters, :name, unique: true
  end
end
