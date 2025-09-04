class Car

  def initialize(make, model, year)
    @make = make
    @model = model
    @year = year
  end

  def display_info
    puts "#{@year} #{@make} #{@model}"
  end

  def is_classic?
    current_year = 2024
    return (current_year - @year) >= 25
  end

  def describe
    return "#{@make} #{@model} #{@year}"
  end
end

car1 = Car.new("Renault", "Captur", 2019)
car2 = Car.new("Toyota", "Corolla", 2009)
car3 = Car.new("Ford", "Escort", 1988)

car1.display_info
puts "Is it a classic car? #{car1.is_classic?}"
puts car1.describe

car2.display_info
puts "Is it a classic car? #{car2.is_classic?}"
puts car2.describe

car3.display_info
puts "Is it a classic car? #{car3.is_classic?}"
puts car3.describe

puts "\n=== Exercise 3: Multiple Objects ==="

car = [car1, car2, car3]

puts "All cars:"
car.each do |car|
  car.display_info
end

classic_count = 0
car.each do |car|
  if car.is_classic?
    classic_count = classic_count + 1
  end
end

puts "\nClassic Cars: #{classic_count} out of #{car.length}"
