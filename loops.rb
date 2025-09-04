
# puts "What is your name?"

# name = gets.chomp

# messages = [

#   "Hello",
#   "How are you",
#   "Who are you",
#   "Where are you",
#   "What are you"
# ]

# 5.times do |i|
#   puts "#{messages[i]} #{name}!"
# end
puts "What is your name?"

name = gets.chomp

messages = [
  "Hello",
  "How are you",
  "Who are you",
  "Where are you",
  "What are you"
]

messages.each do |message|
  puts "#{message} #{name}!"
end

