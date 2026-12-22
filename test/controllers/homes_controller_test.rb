require "test_helper"

class HomesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get homes_index_url
    assert_response :success
  end

  test "should get root" do
    get root_url
    assert_response :success
    assert_select "h1", "self-care-note"
  end
end
