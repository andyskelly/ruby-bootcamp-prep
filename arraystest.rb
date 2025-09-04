$stdout.sync = true

colors = ["blue", "green", "black" ]

colors << "yellow"          

colors.push("purple")

colors.delete("blue")

puts colors.length

puts colors


if colors.include?("black")
  puts "Black is in the array"
else
  puts "Black is not in the array"
end