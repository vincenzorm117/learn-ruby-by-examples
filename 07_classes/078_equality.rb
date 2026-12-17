# 078: When are two objects equal?
#
# By default, `==` means "the same object", so two points with the same
# coordinates are not equal. Define `==` to compare contents. To use objects
# as hash keys or in uniq, also define `eql?` and `hash`, so that equal
# objects give the same hash number.
#
# Run: ./run 78

class Point
  attr_reader :x, :y

  def initialize(x, y)
    @x = x
    @y = y
  end

  def ==(other)
    other.is_a?(Point) && x == other.x && y == other.y
  end
  alias eql? ==

  def hash = [x, y].hash
end

a = Point.new(1, 2)
b = Point.new(1, 2)

p a == b            # true
p a.equal?(b)       # false: still two objects
p [a, b].uniq.size  # 1: uniq uses eql? and hash
p({ a => "found" }[b]) # "found"

# TRY IT: remove the hash method. Do uniq and the hash lookup still work?
