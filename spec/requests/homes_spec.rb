require "rails_helper"

RSpec.describe "Homes", type: :request do
  it "TOPページが正常に表示される" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")

    post user_session_path, params: {
      user: {
        email: "test@example.com",
        password: "password123"
      }
    }
    get root_path
    expect(response).to have_http_status(:ok)
  end
end
