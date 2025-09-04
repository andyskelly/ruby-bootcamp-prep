puts "Enter a sentence"
sentence = gets.chomp
words = sentence.split
puts words

words.uniq.each do |word|
  puts "Processing: #{word}"
  
  # Count how many times this word appears in the original words array
  count = words.count(word)
  puts "#{word} appears #{count} times"
end