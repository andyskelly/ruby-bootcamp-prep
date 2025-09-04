def add_item(inventory)
  puts "What item do you want to add?"
    item = gets.chomp
    puts "How many?"
    quantity = gets.chomp.to_i
    inventory[item] = quantity
    puts "Added #{quantity} #{item} to inventory!"
end

def show_inventory(inventory)
  puts "Current inventory:"
  inventory.each do |item, quantity|
    puts "#{item}: #{quantity}"
  end
end

# start with empty hash
# 
inventory = {}

while true
  puts "\n=== Inventory Manager ==="
  puts "1. Add Item"
  puts "2. Show Inventory"
  puts "3. Quit"
  choice = gets.chomp
  if choice == "1"
    add_item(inventory)
  elsif choice == "2"
    show_inventory(inventory)
  elsif choice = "3"
    puts "Goodbye!"
    break
  end
end