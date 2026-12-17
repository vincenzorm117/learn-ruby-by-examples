# 093: Making your own classes matchable
#
# An array pattern calls `deconstruct` on the value and matches the array it
# gives. A hash pattern calls `deconstruct_keys`. Data and Struct already have
# both, and any class can define them.
#
# Run: ./run 93

class Temperature
  attr_reader :degrees, :scale

  def initialize(degrees, scale)
    @degrees = degrees
    @scale = scale
  end

  def deconstruct = [degrees, scale]

  # keys is the list of keys the pattern asks for, or nil for all.
  def deconstruct_keys(_keys) = { degrees:, scale: }
end

def feel(temperature)
  case temperature
  in [..0, :celsius] then "freezing"
  in { degrees: 30.., scale: :celsius } then "hot"
  in Temperature(degrees, :fahrenheit) then "#{degrees} F, convert it first"
  else "fine"
  end
end

puts feel(Temperature.new(-5, :celsius))
puts feel(Temperature.new(35, :celsius))
puts feel(Temperature.new(70, :fahrenheit))
puts feel(Temperature.new(20, :celsius))

# TRY IT: remove deconstruct. Which patterns stop working?
