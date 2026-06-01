FactoryBot.define do
  factory :user do
    email { Faker::Internet.unique.email }
    password { 'password123' }
    password_confirmation { 'password123' }
    first_name { Faker::Name.first_name }
    last_name { Faker::Name.last_name }
    role { :user }

    trait :admin do
      role { :admin }
    end

    trait :organization_owner do
      role { :organization_owner }
    end
  end

  factory :organization do
    name { Faker::Company.unique.name }
    association :owner, factory: :user
    website { Faker::Internet.url }
    description { Faker::Lorem.sentence }
  end

  factory :team do
    name { Faker::Team.name }
    association :organization
  end

  factory :integration do
    name { "#{Faker::App.name} Integration" }
    association :organization
    provider { [:github, :stripe, :slack].sample }
    api_key { Faker::AlphaNumeric.alphanumeric(number: 32) }
    status { :active }
  end

  factory :dashboard do
    title { Faker::Lorem.sentence }
    association :user
    association :organization
  end
end
