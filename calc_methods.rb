def add(a, b)
  return a + b
end

def subtract(a, b)
  return a - b 
end

def multiply (a, b)
  return a * b 
end

def divide (a, b)
  return a / b 
end

def show_results(num1, num2)
  puts "#{num1} + #{num2} = #{add(num1, num2)}"
  puts "#{num1} - #{num2} = #{subtract(num1, num2)}"
  puts "#{num1} * #{num2} = #{multiply(num1, num2)}"
  puts "#{num1} / #{num2} = #{divide(num1, num2)}"
end

puts "Pick a number:"
first = gets.chomp.to_i
puts "Pick another number:"
second = gets.chomp.to_i

show_results(first, second)
