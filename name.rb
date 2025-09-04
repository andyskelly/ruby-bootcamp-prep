puts "What is your first name?"
first = gets.chomp

puts "Thank you. Now what is your last name?"
last = gets.chomp

puts "Like this? #{first.upcase} #{last.reverse}"

puts "or maybe like this? #{first.reverse} #{last.upcase}?"

puts "wait, wait, i know. like this #{first.swapcase} #{last.capitalize}"

puts "Ok, but seriously. #{first.upcase} #{last.upcase} #{first.downcase} #{last.downcase} #{first.capitalize} #{last.capitalize}"