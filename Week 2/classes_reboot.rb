class Dog 
  def initialize(name)
    @name = name
  end

  def bark
    puts "Woof! I'm #{@name}"
  end
end

buddy = Dog.new("Buddy")
buddy.bark