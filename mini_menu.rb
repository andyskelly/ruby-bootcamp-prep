Words = []

while true

  puts "=== Words ==="
  puts "1. Add Word"
  puts "2. Show List"
  puts "3. Count Words"
  puts "4. Quit"
  puts "Choose an option."
  choice = gets.chomp

  if choice == "1"
    puts "What word do you want to add?"
      word = gets.chomp
      Words << "#{word}:"
    puts "#{word} added to list!"

  elsif choice == "2"
    puts "Your List:"
    puts Words

  elsif choice == "3"
    puts "Your current list"
    puts Words
    puts "You have #{Words.length} words on your list!"

4    
  elsif choice == "4"
    puts "Goodbye"
    break # Exit the loop
  else
    puts "Invalid choice, try again"
      
    end
  end