puts "Enter a number"
number = gets.chomp.to_i
puts "You entered #{number}:"
puts "If you were to double #{number}, it would be #{number * 2}"

if number % 2 == 0
  puts "#{number} is Even"
else
  puts "#{number} is Odd"
end

# puts #{number}

# 1.upto(number) do |i|
#   puts i
#   end

# puts "counting down from #{number}:"
# number.downto(1) do |i|
#   puts i 
#   end

# puts "Even numbers up to #{number}:"
# 1.upto(number) do |i|
#   if i % 2 == 0
#     puts i
#   end
# end

# puts "Odd numbers up to #{number}"
# 1.upto(number) do |i|
#   if i % 2 == 1
#     puts i
#   end

# end
