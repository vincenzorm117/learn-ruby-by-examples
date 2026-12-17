# 080: Struct: a quick class for plain data
#
# `Struct.new` writes a class with attributes, `initialize`, `==`, `to_s` and
# more, from a list of names. Pass a block to add methods. Struct attributes
# can be changed, like attr_accessor ones.
#
# Run: ./run 80

Point = Struct.new(:x, :y) do
  def distance_to_origin = Math.sqrt(x**2 + y**2)
end

a = Point.new(3, 4)
p a                     # #<struct Point x=3, y=4>
p a.x
p a.distance_to_origin  # 5.0
p a == Point.new(3, 4)  # true: compares the attributes

a.x = 10
p a.to_a                # [10, 4]

# Keyword arguments work too.
b = Point.new(x: 1, y: 2)
p b

# Missing values are nil, which can hide mistakes.
p Point.new(1) # #<struct Point x=1, y=nil>

# TRY IT: add a method `+(other)` that adds two points.
