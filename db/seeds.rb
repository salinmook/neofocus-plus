puts "Creating Neofocus levels..."
[
    { level_number: 1, passing_hit: 12, time_limit: 50 },
    { level_number: 2, passing_hit: 12, time_limit: 50 },
    { level_number: 3, passing_hit: 10, time_limit: 50 }
].each do |attrs|
    level = Level.find_or_initialize_by(level_number: attrs[:level_number])
    level.update!(attrs)
end
puts "Finished! #{Level.count} levels ready"

puts "Creating Admin user..."
User.find_or_create_by!(email: "admin@neofocus.com") do |user|
    user.password = ENV.fetch("ADMIN_PASSWORD")
    user.name = "Admin"
end
puts "Finished! Seed data is ready."