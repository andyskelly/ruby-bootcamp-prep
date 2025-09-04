person = {
  "name" => "Andrew",
  "age" => "46",
  "language" => "Ruby"
}

puts "Before: #{person}"

#add a new key value pair
person["city"] = "Frankfurt"

person["age"] = 47

puts "After #{person}"
puts "Name: #{person["name"]}"
puts "Age: #{person["age"]}"
puts "City: #{person["city"]}"


# puts person["name"]
# puts person["age"]
# puts person["language"]
