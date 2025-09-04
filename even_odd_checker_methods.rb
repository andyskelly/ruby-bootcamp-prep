def is_even?(number)
  return number % 2 == 0
end

def analyze_number(number)
  if is_even?(number)
    return "#{number} is even"
  else
    return "#{number} is odd"
  end
end


puts analyze_number(7)
puts analyze_number(12)
puts analyze_number(33)

if is_even?(10)
  puts "10 can be split evenly"
end