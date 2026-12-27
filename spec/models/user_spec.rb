require 'rails_helper'

RSpec.describe User, type: :model do
  it "正常なデータなら有効であること" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    user = User.new(email: "test@example.com", password: "password123")
    expect(user.valid?).to be true
  end

  it "メールアドレスがなければ無効" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    user = User.new(email: nil, password: "password123")
    expect(user.valid?).to be false
  end

  it "パスワードがなければ無効" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    user = User.new(email: "test@example.com", password: nil)
    expect(user.valid?).to be false
  end

  it "メールアドレスが重複している場合は無効" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")
    duplicate_user = User.new(email: "test@example.com", password: "password123")
    expect(duplicate_user.valid?).to be false
  end

  it "初期キャラクターが自動で設定される" do
    character = Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    user = User.new(email: "test@example.com", password: "password123")
    user.valid?
    expect(user.character_id).to eq(character.id)
  end

  it "ニックネームを変更してもキャラクターは変更されない" do
    character = Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    user = User.create!(email: "test@example.com", password: "password123")
    expect(user).not_to receive(:assign_initial_character)
    user.update!(nickname: "みさと")
    expect(user.character_id).to eq(character.id)
  end
end
