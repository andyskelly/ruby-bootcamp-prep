puts "Welcome to the shop. What is your name?"

name = gets.chomp

puts "Thank you #{name}, what are you looking to buy today?"

item = gets.chomp

puts "We do have #{item}. How many do you need?"

quantity = gets.chomp.to_i

puts "Ok great. I'm not wearing my glasses - can you tell me how much it costs?"

price = gets.chomp.to_f

puts "If you need #{quantity} of #{item}, and they are #{price}. that would make your total be " "#{quantity} * #{price} = #{quantity * price}"