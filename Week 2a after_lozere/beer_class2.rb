class Beer

  def initialize(name, style, abv)
    @name = name
    @style = style
    @abv = abv
  end

  def display_info
    puts "Beer: #{@name}, Style: #{@style}, ABV: #{@abv}%"
  end

  def is_strong?
    return @abv > 7
  end

  def describe
    return "#{@name} is a #{@style} with #{@abv}% alcohol"
  end
end

beer1 = Beer.new("Kolsch", "German Lager", 4.8)
beer2 = Beer.new("IPA", "American IPA", 6.5)
beer3 = Beer.new("Imperial Stout", "Russian Imperial Stout", 9.2)


beer1.display_info
puts "Is Strong? #{beer1.is_strong?}"
puts beer1.describe

beer2.display_info
puts "Is Strong? #{beer2.is_strong?}"
puts beer2.describe

beer3.display_info
puts "Is strong? #{beer3.is_strong?}"
puts beer3.describe


puts "\n=== Exercise 3: Multiple Objects ==="

beers = [beer1, beer2, beer3]

puts "All beers:"
beers.each do |beer|
  beer.display_info
end

strong_count = 0
beers.each do |beer|
  if beer.is_strong?
    strong_count = strong_count + 1
  end
end

puts "\nStrong beers: #{strong_count} out of #{beers.length}"
