inventory = []

while true
  puts "=== Inventory Manager ==="
  puts "1. Add Item"
  puts "2. Show Inventory"
  puts "3. Remove Item (Entirely)"
  puts "4. Reduce Items (by quantity)"
  puts "5. Quit"
  puts "Choose an option."
  choice = gets.chomp

  if choice == "1"
    puts "What item do you want to add?"
      item_name = gets.chomp
      puts "How many do you have?"
      quantity = gets.chomp.to_i
      inventory << "#{item_name}: #{quantity}"
    puts "Added to inventory!"

  elsif choice == "2"
    puts "Your Inventory:"
    puts inventory

  elsif choice == "3"
    puts "Your current inventory"
    puts inventory
    puts "Which item do you want to remove? (Just the name)"
      item_name = gets.chomp
      found_item = nil
  inventory.each do |item|
    if item.start_with?(item_name + ":")
      found_item = item
      break
    end
  end


  if found_item
    inventory.delete(found_item)
    puts "Removed: #{found_item}"
  else
    puts "Item not found!"
  end

elsif choice == "4"
  puts "Your current inventory:"
  puts inventory
  puts "Which item do you want to reduce?"
    item_name = gets.chomp

    found_item = nil
    inventory.each do |item|
      if item.start_with?(item_name + ":")
        found_item = item
        break
      end
    end

    if found_item 
      current_qty = found_item.split(": ")[1].to_i
      puts "You have #{current_qty} #{item_name}. How many do you want to remove?"
      remove_qty = gets.chomp.to_i

      if remove_qty >= current_qty
      inventory.delete(found_item)
      puts "Removed all #{item_name} from Inventory"
    else
      new_qty = current_qty - remove_qty
      inventory.delete(found_item)
      inventory << "#{item_name}: #{new_qty}"
      puts "Removed #{remove_qty} #{item_name}. #{new_qty} remaining."
    end
  else
    puts "Item not found"
  end

  elsif choice == "5"
    puts "Goodbye"
    break # Exit the loop
  else
    puts "Invalid choice, try again"
  end
end

