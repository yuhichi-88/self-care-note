# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Character.find_or_create_by!(name: "ねこ") do |character|
  character.image_path = "characters/cat.png"
end

Character.find_or_create_by!(name: "いぬ") do |character|
  character.image_path = "characters/dog.png"
end

Character.find_or_create_by!(name: "ひよこ") do |character|
  character.image_path = "characters/chick.png"
end
