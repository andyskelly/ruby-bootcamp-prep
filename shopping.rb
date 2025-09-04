shopping_list = []
while true
puts "what do we need to buy?"
item = gets.chomp
if item == "done"
  puts "OK then, that is #{shopping_list.length} items"
  puts "Here is your list"
  puts shopping_list 
  break
elsif item.empty? 
  puts "I didn't get that, try again"
else
  shopping_list << item
  puts "ok got it, what else?"
end
end