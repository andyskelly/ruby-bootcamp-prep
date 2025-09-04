puts "what is your starting gravity?"

SG = gets.chomp.to_f

puts "what is your final gravity?"

FG = gets.chomp.to_f


def caluclate_abv (original_gravity, final_gravity)
  return (original_gravity - final_gravity) * 131.25
end

abv = caluclate_abv(SG, FG)
puts "Your beer is #{abv.round(1)}% abv"