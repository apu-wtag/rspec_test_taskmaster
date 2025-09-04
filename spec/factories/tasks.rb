FactoryBot.define do
  factory :task do
    title { Faker::Lorem.sentence }
    completed_at { nil }
    association :project
  end
end
