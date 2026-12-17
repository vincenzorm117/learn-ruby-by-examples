# 076: Methods on the class itself
#
# `def self.name` defines a method you call on the class, not on its objects,
# like `new` is. These suit alternative ways to build an object. Constants
# defined in a class belong to it, and are reached from outside with ::.
#
# Run: ./run 76

class Temperature
  ABSOLUTE_ZERO = -273.15

  attr_reader :celsius

  def initialize(celsius)
    @celsius = celsius
  end

  def self.from_fahrenheit(f)
    new((f - 32) * 5 / 9.0) # new is self.new, called on the class
  end

  def self.freezing = new(0)
end

p Temperature.from_fahrenheit(212).celsius # 100.0
p Temperature.freezing.celsius             # 0
p Temperature::ABSOLUTE_ZERO

# Temperature.new(5).from_fahrenheit(1) # ERROR NoMethodError: undefined method 'from_fahrenheit' for an instance of Temperature

# TRY IT: add a class method `boiling` that gives a Temperature of 100.
