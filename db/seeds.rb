# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Chicago monuments (idempotent: only create if not already present)
chicago_monuments = [
  {
    name: "Shedd Aquarium",
    description: "One of the world's largest indoor aquariums, home to thousands of aquatic animals including beluga whales, dolphins, and sea otters.",
    image: "https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=800",
    address_1: "1200 S DuSable Lake Shore Dr",
    address_2: "",
    city: "Chicago",
    state: "Illinois",
    country: "United States",
    zip: 60605,
    latitude: 41.8672,
    longitude: -87.6154,
    date_of_significance: "1930-05-30",
    wikipedia_link: "https://en.wikipedia.org/wiki/Shedd_Aquarium",
    monuments_to_logs_count: 0,
    reviews_count: 0
  },
  {
    name: "Navy Pier",
    description: "A 3,300-foot pier on the Chicago shoreline of Lake Michigan, featuring parks, restaurants, shops, and the Centennial Wheel.",
    image: "https://images.unsplash.com/photo-1506929562872-bb421503ef21?w=800",
    address_1: "600 E Grand Ave",
    address_2: "",
    city: "Chicago",
    state: "Illinois",
    country: "United States",
    zip: 60611,
    latitude: 41.8919,
    longitude: -87.6051,
    date_of_significance: "1916-07-15",
    wikipedia_link: "https://en.wikipedia.org/wiki/Navy_Pier",
    monuments_to_logs_count: 0,
    reviews_count: 0
  },
  {
    name: "Museum of Science and Industry",
    description: "The largest science museum in the Western Hemisphere, housed in the former Palace of Fine Arts from the 1893 World's Columbian Exposition.",
    image: "https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800",
    address_1: "5700 S DuSable Lake Shore Dr",
    address_2: "",
    city: "Chicago",
    state: "Illinois",
    country: "United States",
    zip: 60637,
    latitude: 41.7910,
    longitude: -87.5834,
    date_of_significance: "1933-06-19",
    wikipedia_link: "https://en.wikipedia.org/wiki/Museum_of_Science_and_Industry_(Chicago)",
    monuments_to_logs_count: 0,
    reviews_count: 0
  },
  {
    name: "Cloud Gate",
    description: "A public sculpture by Anish Kapoor in Millennium Park. Its reflective surface and bean-like shape have made it an icon of Chicago.",
    image: "https://images.unsplash.com/photo-1531218150217-54595bc2b934?w=800",
    address_1: "201 E Randolph St",
    address_2: "Millennium Park",
    city: "Chicago",
    state: "Illinois",
    country: "United States",
    zip: 60602,
    latitude: 41.8827,
    longitude: -87.6233,
    date_of_significance: "2006-05-15",
    wikipedia_link: "https://en.wikipedia.org/wiki/Cloud_Gate",
    monuments_to_logs_count: 0,
    reviews_count: 0
  },
  {
    name: "Field Museum",
    description: "A natural history museum known for Sue the T. rex, ancient Egyptian exhibits, and collections in anthropology, botany, and zoology.",
    image: "https://images.unsplash.com/photo-1596464716127-f2a82984de30?w=800",
    address_1: "1400 S DuSable Lake Shore Dr",
    address_2: "",
    city: "Chicago",
    state: "Illinois",
    country: "United States",
    zip: 60605,
    latitude: 41.8663,
    longitude: -87.6173,
    date_of_significance: "1921-05-02",
    wikipedia_link: "https://en.wikipedia.org/wiki/Field_Museum_of_Natural_History",
    monuments_to_logs_count: 0,
    reviews_count: 0
  }
]

chicago_monuments.each do |attrs|
  Monument.find_or_create_by!(name: attrs[:name], city: attrs[:city]) do |m|
    m.assign_attributes(attrs)
  end
end