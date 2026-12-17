# 135: Defining operators
#
# Most operators are methods, so a class can define them: +, -, *, ==, <=>,
# [], []=, << and the unary -@ (minus in front). `a + b` calls `a.+(b)`.
# `+=` comes free with +.
#
# Run: ./run 135

Vector = Data.define(:x, :y) do
  def +(other) = Vector.new(x + other.x, y + other.y)
  def -(other) = Vector.new(x - other.x, y - other.y)
  def *(scale) = Vector.new(x * scale, y * scale)
  def -@ = Vector.new(-x, -y)
  def [](index) = to_a.fetch(index)
  def to_a = [x, y]
  def to_s = "(#{x}, #{y})"
end

a = Vector.new(1, 2)
b = Vector.new(3, 4)

puts a + b
puts b - a
puts a * 3
puts(-a)
p a[0]

total = Vector.new(0, 0)
total += a # works because + exists
total += b
puts total

# puts 3 * a # ERROR TypeError: Vector can't be coerced into Integer

# TRY IT: the ERROR line needs the next lesson. Try it now, then read on.
