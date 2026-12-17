# 073: Classes
#
# A class describes a kind of object. `ClassName.new` makes an object of that
# class, and passes its arguments to `initialize`. Variables starting with @
# are instance variables: each object has its own set, and they last as long
# as the object.
#
# Run: ./run 73

class Point
  def initialize(x, y)
    @x = x
    @y = y
  end

  def describe
    "(#{@x}, #{@y})"
  end
end

a = Point.new(1, 2)
b = Point.new(5, 7)
puts a.describe
puts b.describe

p a        # #<Point:0x... @x=1, @y=2>
p a.class  # Point

# puts a.x # ERROR NoMethodError: undefined method 'x' for an instance of Point

# TRY IT: add a method `move(dx, dy)` that changes @x and @y.
