puts "Enter a sentence"
sentence = gets.chomp
words = sentence.split
puts words
word_counts = []

words.each do |word|
  puts "Processing: #{word}"

  #check if seen before
  found = false
  word_counts.each do |item|
    if item.include?(word) #if this word is already being tracked
    # to be figured out
    found = true
    end
  end

if !found
  word_counts << "#{word}: 1"
  end
end