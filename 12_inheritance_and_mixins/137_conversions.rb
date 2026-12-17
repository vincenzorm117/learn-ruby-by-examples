# 137: Conversion methods
#
# Short names such as to_s, to_a and to_i are explicit conversions, which you
# call when you want one. Long names such as to_str and to_ary are implicit:
# defining them says "my object really is a kind of string or array", and
# Ruby will use it as one without being asked.
#
# Run: ./run 137

class Name
  def initialize(first, last)
    @first = first
    @last = last
  end

  def to_s = "#{@first} #{@last}"   # explicit: for printing
  def to_str = to_s                 # implicit: can stand in for a String
end

class Pair
  def initialize(a, b) = @items = [a, b]
  def to_ary = @items # implicit: can be unpacked like an Array
end

name = Name.new("Ada", "Lovelace")
puts "Hello, " + name # + needs a String, and to_str provides one

first, second = Pair.new(1, 2) # parallel assignment uses to_ary
p first, second

# Kernel conversion functions use these too, and fail loudly.
p Array(nil), Array([1]), Array(1..3)
p String(42)

# "x" + 5 # ERROR TypeError: no implicit conversion of Integer into String

# TRY IT: remove to_str. What does "Hello, " + name say now?
