puts "Pick a number, any number"

var1 = gets.chomp.to_i

puts "Ok you chose #{var1}. Now choose another number"

var2 = gets.chomp.to_i 

puts "Ok. Here is what you can do with those numbers"
puts "#{var1} + #{var2} = #{var1 + var2}"
puts "#{var1} - #{var2} = #{var1 - var2}"
puts "#{var1} * #{var2} = #{var1 * var2}"
puts "#{var1} / #{var2} = #{var1 / var2}"