require "rails_helper"

RSpec.describe "Homes", type: :request do
  it "TOPページが正常に表示される" do
    get root_path
    expect(response).to have_http_status(:ok)
  end
end
