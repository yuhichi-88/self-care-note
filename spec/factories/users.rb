FactoryBot.define do
  factory :user do
    email { "test@example.com" }
    password { "password123" }
    association :character
  end
end
