guesses = []
secret = rand(1..10)
while true
  puts "pick a number, any number, between 1 and 10"
  guess = gets.chomp.to_i
  guesses << guess              # add guess AFTER you get it
  if guess == secret
    puts "You got it!"
    break
  elsif guess > secret
    puts "Too high! Try again"
    puts "Here is what you've picked: #{guesses}"
  elsif guess < secret
    puts "Too low! Try again"
    puts "Here is what you've picked: #{guesses}"
  end
end



# guesses = []
# secret = rand(1..10)   # random number from 1 to 10
# while true
# puts "pick a number, any number, between 1 and 10"
# guess = gets.chomp.to_i
# guesses << guess   # add each guess to the array
# if guess == secret
#   puts "You got it!"
#   break

# elsif guess >3
#   puts "Too high! Try again"
#   puts "Here is what you've picked: #{guesses}"

# elsif guess <3
#   puts "Too low! Try again"
#   puts "Here is what you've picked: #{guesses}"
# end
# end



# if grade >= 90
#   puts "A grade - good job!"
# elsif grade >= 80
#   puts "B grade - well done!"
# elsif grade >= 70
#   puts "C grade - not the worst"
# elsif grade >== 60
#   puts "D.... we've got some studying to do"
# else
#   puts "F grade - did you even try?"
# end