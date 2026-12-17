# 136: Letting numbers work with your class
#
# `a * 3` calls a's method, but `3 * a` calls Integer#*, which does not know
# your class. Integer then asks your object to `coerce` itself: give back a
# pair that can be multiplied the other way round.
#
# Run: ./run 136

class Meters
  attr_reader :value

  def initialize(value) = @value = value

  def *(number) = Meters.new(value * number)
  def +(number) = Meters.new(value + number)

  # Integer#* calls this with itself as the argument, then works out
  # first * second with the pair we give back. For * and +, the order does
  # not matter, so `3 * meters` can simply become `meters * 3`.
  def coerce(number) = [self, number]

  def to_s = "#{value} m"
end

puts Meters.new(5) * 3
puts 3 * Meters.new(5)
puts 2 + Meters.new(5)

# TRY IT: remove coerce and run again. Why would - need a different coerce?
