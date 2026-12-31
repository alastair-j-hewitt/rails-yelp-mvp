require 'faker'

categories = %w[belgian chinese french italian japanese]

5.times do
  name = Faker::JapaneseMedia::DragonBall.unique.character
  Restaurant.find_or_create_by!(name: name) do |restaurant|
    restaurant.address = Faker::Movies::VForVendetta.quote
    restaurant.category = categories.sample
    restaurant.rating = rand(0..5)
  end
end
