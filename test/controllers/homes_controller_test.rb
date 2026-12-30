require "test_helper"

class HomesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")

    post user_session_path, params: {
      user: {
        email: "test@example.com",
        password: "password123"
      }
    }
    get homes_index_url
    assert_response :success
  end

  test "should get root" do
    Character.create!(name: "テスト用ねこ", image_path: "characters/cat.png")
    User.create!(email: "test@example.com", password: "password123")

    post user_session_path, params: {
      user: {
        email: "test@example.com",
        password: "password123"
      }
    }
    get root_url
    assert_response :success
    assert_select "h1", "self-care-note"
  end
end
