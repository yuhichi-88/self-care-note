require 'rails_helper'

RSpec.describe User, type: :model do
  it "正常なデータなら有効であること" do
    character = create(:character)
    user = build(:user, character: character)
    expect(user.valid?).to be true
  end

  it "メールアドレスがなければ無効" do
    character = create(:character)
    user = build(:user, email: nil, character: character)
    expect(user.valid?).to be false
  end

  it "パスワードがなければ無効" do
    character = create(:character)
    user = build(:user, email: "test@example.com", character: character, password: nil)
    expect(user.valid?).to be false
  end

  it "メールアドレスが重複している場合は無効" do
    character = create(:character)
    user = create(:user, character: character)
    duplicate_user = build(:user, email: user.email, character: character)
    expect(duplicate_user.valid?).to be false
  end

  it "初期キャラクターが自動で設定される" do
    character = create(:character)
    user = build(:user, character: nil)
    user.valid?
    expect(user.character_id).to eq(character.id)
  end

  it "ニックネームを変更してもキャラクターは変更されない" do
    character = create(:character)
    user = create(:user, character: character)
    expect(user).not_to receive(:assign_initial_character)
    user.update!(nickname: "みさと")
    expect(user.character_id).to eq(character.id)
  end

  it "パスワードが6文字未満の場合は無効" do
    character = create(:character)
    user = build(:user, character: character, password: "pas12")
    expect(user.valid?).to be false
  end

  it "パスワードが128文字を超える場合は無効" do
    character = create(:character)
    user = build(:user, character: character, password: "a" * 129)
    expect(user.valid?).to be false
  end
end
