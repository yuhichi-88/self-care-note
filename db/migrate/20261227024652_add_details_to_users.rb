class AddDetailsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :nickname, :string
    add_column :users, :character_name, :string
    add_reference :users, :character, null: false, foreign_key: true
  end
end
