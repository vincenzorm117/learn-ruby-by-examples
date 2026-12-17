# 140: Classes are objects too
#
# A class is an object of class Class, and Class is a subclass of Module.
# Every class has a superclass chain ending in BasicObject. That is why
# classes can have methods, instance variables and constants of their own.
#
# Run: ./run 140

p String.class          # Class
p Class.superclass      # Module
p Module.superclass     # Object
p Object.superclass     # BasicObject
p BasicObject.superclass # nil: the top

# A class can be stored in a variable and passed around like any value.
kind = [Array, Hash, String].sample
p kind.new

# Classes can even be made without the class keyword.
Point = Class.new do
  attr_reader :x

  def initialize(x) = @x = x
end
p Point.new(3).x
p Point.name # "Point": named by the constant it was assigned to

# TRY IT: print Comparable.class and Kernel.class.
