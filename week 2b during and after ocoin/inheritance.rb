class Vehicle
  def initialize (make, model)
    @make = make
    @model = model
  end

  def display_info
      puts "#{@make} #{@model}"
  end

  def start_engine
      puts "Engine starting..."
  end

end

class Car < Vehicle
  def honk
    puts "Beep Beep!"
  end

  def start_engine
    super
    puts "Car is ready to drive"
  end
end

class Motorcycle < Vehicle
  def rev_engine
    puts "Vroom vroom!"
  end

  def start_engine
    super
    puts "Motorcycle is ready to ride!"
  end
end

car = Car.new("Toyota", "Corolla")
bike = Motorcycle.new("Honda", "CBR")
car.start_engine
bike.start_engine
car.honk

bike.display_info
bike.rev_engine