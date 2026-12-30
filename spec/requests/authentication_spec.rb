require "rails_helper"

RSpec.describe "authentication", type: :request do
  it "正常に会員登録できること" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")

    expect {
      post user_registration_path, params: {
        user: {
          email: "test@example.com",
          password: "password123",
          password_confirmation: "password123"
        }
      }
    }.to change(User, :count).by(1)
  end

  it "パスワードと確認用パスワードが一致しない場合、会員登録は無効" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")

    expect {
      post user_registration_path, params: {
        user: {
          email: "test@example.com",
          password: "password123",
          password_confirmation: "password124"
        }
      }
    }.to change(User, :count).by(0)
  end

  it "正常にログインできること" do
  Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
  User.create!(email: "test@example.com", password: "password123")

  post user_session_path, params: {
    user: {
      email: "test@example.com",
      password: "password123"
    }
  }

  get root_path
  expect(response.body).to include("ログアウト")
end

  it "間違ったパスワードではログインできないこと" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")

    post user_session_path, params: {
      user: {
        email: "test@example.com",
        password: "password456"
      }
    }

    get root_path
    expect(response).to redirect_to(new_user_session_path)
  end

  it "正常にログアウトできること" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")

    post user_session_path, params: {
      user: {
        email: "test@example.com",
        password: "password123"
      }
    }

    get root_path
    expect(response.body).to include("ログアウト")

    delete destroy_user_session_path

    get root_path
    expect(response).to redirect_to(new_user_session_path)
  end

  it "未ログインの場合ログイン画面に遷移すること" do
    get homes_index_path
    expect(response).to redirect_to(new_user_session_path)
  end
end
