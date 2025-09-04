puts "Type whatever you want, and I will give you some statistics on it"

input = gets.chomp

# puts "Did you know that there are " + input.split.length.to_s + " words, with " + input.length.to_s + " characters in " + input.upcase + "?"



puts "Did you know that there are #{input.split.length} words, with #{input.length} characters in #{input.upcase}?"