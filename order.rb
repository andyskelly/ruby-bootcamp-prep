puts "Welcome to McDonalds, may I have your name please?"

name = gets.chomp

puts "Thank you, #{name}, what can I get for you?"

food = gets.chomp

puts "Ok, #{name}, you would like a #{food}. Do you want the 6€ #{food} or the 12€ #{food}?"

price = gets.chomp.to_i

puts "Ok, so we have a #{price}€ #{food} for #{name} Would you like to add a tip?"

tip = gets.chomp.to_i

puts "Great! Here is your receipt, it will just be a moment." 

puts "ITEMIZED"
puts "1 #{food} @ #{price}€"
puts "Additional tip = #{price * tip / 100.0}€ (Thank you very much!)"
puts "Grand total = #{price + (price * tip / 100.0)}€ "