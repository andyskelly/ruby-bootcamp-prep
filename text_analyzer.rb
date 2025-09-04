while true
  puts "Please enter 'Ruby is Fun'"
  input = gets.chomp
  
  if input.downcase == "ruby is fun"
    words = input.split
    puts "Did you know that there are #{words.length} words, with #{input.length} characters in #{input.upcase}?"
    puts "Reversed: #{input.reverse}"
    puts "The longest word is #{words.max_by(&:length)}"
    break  # Exit the loop when they get it right
  else
    puts "Please try again - type exactly 'Ruby is Fun'"
  end
end

words = input.split 

puts "Did you know that there are #{input.split.length} words, with #{input.length} characters in #{input.upcase}?"
puts "#{input.reverse}"

puts "The longest word is #{words.max_by(&:length)}"
