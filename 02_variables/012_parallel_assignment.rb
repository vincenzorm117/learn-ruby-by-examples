# 012: Assigning several variables at once
#
# Put several names on the left of `=` and several values on the right, and
# each name gets the value in the same position. This also swaps two
# variables without a temporary one.
#
# Run: ./run 12

x, y = 1, 2
puts "x=#{x} y=#{y}"

x, y = y, x
puts "swapped: x=#{x} y=#{y}"

# Too few values: the extra names get nil. Too many: the extras are dropped.
a, b, c = 10, 20
p [a, b, c]

# A * in front of a name collects whatever is left over into a list.
first, *rest = 1, 2, 3, 4
p first, rest

# A list on the right is unpacked in the same way.
name, age = ["Ada", 36]
puts "#{name} is #{age}"

# TRY IT: try `*start, last = 1, 2, 3, 4` and print both.
