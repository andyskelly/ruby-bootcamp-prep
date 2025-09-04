inventory = {
  "apples" => 5,
  "oranges" => 3,
  "bananas" => 8
}

puts "Current inventory:"
inventory.each do |item, quantity|
  puts "#{item}: #{quantity}"
end

puts "\nYou have #{inventory["apples"]} apples"

# add new item

inventory["grapes"] = 12

# update existing item

inventory["apples"] = inventory["apples"] + 2

puts "\nAfter changes:"
inventory.each do |item, quantity|
  puts "#{item}: #{quantity}"
end