inventory = {
  "apples" => 5,
  "oranges" => 3,
  "bananas" => 8,
  "grapes" => 12
}

puts "=== Hash Information ==="
puts "Number of items: #{inventory.length}"
puts "All item names: #{inventory.keys}"
puts "All Quantities: #{inventory.values}"

puts "\n=== Checking if items exist ==="
if inventory.has_key?("apples")
  puts "We have apples in stock!"
else
  puts "No apples available"
end

puts "\n=== Total Quantity ==="
total = inventory.values.sum 
puts "Total items in inventory: #{total}"

puts "\n=== Finding items with low stock ==="
inventory.each do |item, quantity|
  if quantity < 5
    puts "#{item} is running low (#{quantity} left)"
  end
end