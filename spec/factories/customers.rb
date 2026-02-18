FactoryBot.define do
  factory :customer do
    sequence(:name) { |n| "Customer #{n}" }
    sequence(:email) { |n| "customer#{n}@test.com" }
    phone { "3001234567" }
    address { "Calle 123, Ciudad" }
    orders_count { 0 }
  end
end
