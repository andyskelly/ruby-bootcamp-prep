puts "Enter your name:"
name = gets.chomp

puts "Thank you, #{name}, now enter your age:"
age = gets.chomp.to_i

puts "Great, now tell me your favorite style of beer"

beer = gets.chomp

puts "So if I understand correctly, you are #{name}, you are #{age} years old, and you love a good #{beer}?"
