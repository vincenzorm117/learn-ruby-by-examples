# 130: Comparable: comparisons from <=>
#
# Define `<=>` and include Comparable, and you get <, <=, ==, >, >=,
# between? and clamp for free. Sorting and min and max then also work on
# lists of your objects.
#
# Run: ./run 130

class Version
  include Comparable

  attr_reader :parts

  def initialize(text) = @parts = text.split(".").map(&:to_i)

  def <=>(other) = parts <=> other.parts # arrays compare element by element

  def to_s = parts.join(".")
end

a = Version.new("1.10.0")
b = Version.new("1.9.3")

p a > b                     # true, though "1.10.0" < "1.9.3" as text
p a == Version.new("1.10")  # false: [1, 10, 0] and [1, 10] differ
puts [a, b, Version.new("0.1")].sort.join(", ")
puts [a, b].max
p b.between?(Version.new("1.0"), a)

# TRY IT: add a Money class with an amount, and sort a list of them.
