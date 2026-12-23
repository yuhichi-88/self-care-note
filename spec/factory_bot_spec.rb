require "rails_helper"

FactoryBot.define do
  factory :sample_data, class: Hash do
    name { "sample" }
  end
end

RSpec.describe "FactoryBotの設定" do
  it "createメソッドが使えること" do
    expect(self.respond_to?(:create)).to be true
  end

  it "テストデータを生成できること" do
    data = attributes_for(:sample_data)
    expect(data[:name]).to eq("sample")
  end
end
