grades = {
  "Alice" => 85,
  "Bob" => 92,
  "Charlie" => 78,
  "Diana" => 96
}

while true
  puts "\n=== Grade Book Manager ==="
  puts "1. Show All Grades"
  puts "2. Add Student"
  puts "3. Show Analysis"
  puts "4. Quit"
  puts "Choose an option"
  choice = gets.chomp


  if choice == "1"
    puts "=== Class Grades ==="
grades.each do |student, grade|
  puts "#{student}: #{grade}%"
end

  elsif choice == "2"

  puts "Enter student name:"
  name = gets.chomp
  puts "Enter grade"
  grade = gets.chomp.to_i
  grades[name] = grade
  puts "Added #{name} with grade #{grade}%"
  
  
  elsif choice == "3"
  puts "\n=== Honor Roll (90% or higher) ==="
grades.each do |student, grade|
  if grade >= 90
    puts "#{student} - #{grade}%"
  end
end


puts "\n=== Students who need help (Below 80%) ===="
grades.each do |student, grade|
  if grade < 80
    puts "#{student} - #{grade}%"
  end
end

    
  elsif choice == "4"
    puts "Goodbye!"
    break

  else
    puts "Invalid Choice, try again"
  end
end