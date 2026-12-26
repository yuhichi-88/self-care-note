require 'rails_helper'

RSpec.describe Character, type: :model do
  it "正常なデータなら有効であること" do
    character = Character.new(name: "ぱんだ", image_path: "characters/panda.png")
    expect(character.valid?).to be true
  end

  it "名前がなければ無効" do
    character = Character.new(name: nil, image_path: "characters/panda.png")
    expect(character.valid?).to be false
  end

  it "画像パスがなければ無効" do
    character = Character.new(name: "ぱんだ", image_path: nil)
    expect(character.valid?).to be false
  end

  it "名前が重複している場合は無効" do
    Character.create!(name: "ぱんだ", image_path: "characters/panda.png")
    duplicate_character = Character.new(name: "ぱんだ", image_path: "characters/panda.png")
    expect(duplicate_character.valid?).to be false
  end
end
