grades = {
  "Alice" => 85,
  "Bob" => 92,
  "Charlie" => 78,
  "Diana" => 96
}

puts "=== Class Grades ==="
grades.each do |student, grade|
  puts "#{student}: #{grade}%"
end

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