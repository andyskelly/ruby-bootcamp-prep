class Beer
  def initialize(name, style)
    @name = name
    @style = style
  end

  def display_info
    puts "Beer: #{@name}, Style: #{@style}"
  end
end

my_beer = Beer.new("Kolsch", "German Lager")

my_beer.display_info
