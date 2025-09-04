puts "what was your grade?"

grade = gets.chomp.to_i

if grade >= 90
  puts "A grade - good job!"
elsif grade >= 80
  puts "B grade - well done!"
elsif grade >= 70
  puts "C grade - not the worst"
elsif grade >== 60
  puts "D.... we've got some studying to do"
else
  puts "F grade - did you even try?"
end

