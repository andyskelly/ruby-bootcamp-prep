scores = [87, 44, 98, 88, 86, 92]

puts scores

total = scores.sum
puts "Total: #{total}"

count = scores.length
puts "Count: #{count}"
average = total / count.to_f
puts "Average: #{average}"


if average >= 90
  puts "Grade: A"
elsif average >= 80
  puts "Grade: B"
elsif average >= 70
  puts "Grade: C"
elsif average >= 60
  puts "Grade: D"
else
  puts "Grade: F"
end