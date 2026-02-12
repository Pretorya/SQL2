# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "🌱 Seeding database..."

Stroll.destroy_all
Dog.destroy_all
Dogsitter.destroy_all
City.destroy_all

# Création des villes
cities = City.create!([
  { city_name: "Paris" },
  { city_name: "Lyon" },
  { city_name: "Marseille" },
  { city_name: "Bordeaux" }
])

puts "🏙 Cities created"

# Création des dogsitters
dogsitters = []

10.times do |i|
  dogsitters << Dogsitter.create!(
    first_name: "Dogsitter#{i+1}",
    last_name: "Lastname#{i+1}",
    city: cities.sample
  )
end

puts "🧍 Dogsitters created"

# Création des chiens
dogs = []

12.times do |i|
  dogs << Dog.create!(
    name: "Dog#{i+1}",
    city: cities.sample
  )
end

puts "🐕 Dogs created"

# Création des strolls (promenades)
strolls = []

20.times do
  strolls << Stroll.create!(
    day: Faker::Date.forward(days: 10),
    time: rand(8..20),
    dogsitter: dogsitters.sample,
    dog: dogs.sample
  )
end

puts "🚶 Strolls created"

puts "✅ Seeding finished!"
