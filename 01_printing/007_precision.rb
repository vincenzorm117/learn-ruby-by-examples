# 007: Precision
#
# For decimal numbers, `%.2f` shows exactly two digits after the point,
# rounding as needed. `round` does the same to the number itself, which gives
# you a number back rather than text.
#
# Run: ./run 7

pi = 3.14159265

puts format("%.2f", pi)    # 3.14
puts format("%.0f", pi)    # 3
puts format("%8.3f|", pi)  # width 8, three decimals
puts pi.round(2)           # 3.14, a number

puts format("%.2f", 2)     # 2.00: whole numbers work too
puts 2.0.round(2)          # 2.0: round does not add zeros, format does

# Other handy conversions.
puts format("%x", 255)     # ff (hexadecimal)
puts format("%b", 5)       # 101 (binary)
puts format("%e", 12345.678) # 1.234568e+04
puts format("%.3s", "banana") # ban: precision on text keeps the start

# TRY IT: print 1.005 with "%.2f". Lesson 020 explains the surprise.
