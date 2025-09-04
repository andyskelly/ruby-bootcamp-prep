def show_menu
 puts "=== Words ==="
 puts "1. Add Word"
 puts "2. Show List"
 puts "3. Count Words"
 puts "4. Quit"
 puts "Choose an option:"
end

def add_word(words)
  puts "What word do you want to add?"
    word = gets.chomp
    words << word
    puts "#{word} added to list!"
end

def show_words(words)
  puts "Your list:"
  puts words
end

def count_words(words)
  puts "You have #{words.length} words on your list!"
end

# main program

words = [] 
while true
  show_menu
  choice = gets.chomp
  
  if choice == "1"
    add_word(words)
  elsif choice == "2"
    show_words(words)
  elsif choice == "3"
    count_words(words)
  elsif choice == "4"
    puts "Goodbye!"
    break
  else
    puts "Invalid choice,try again"
  end
end