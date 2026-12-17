# 020: Decimal numbers
#
# A number with a decimal point is a Float, stored in binary with about 16
# significant digits. Most decimal fractions cannot be stored exactly, so
# small errors appear. Never compare floats with == after arithmetic.
#
# Run: ./run 20

puts 0.1 + 0.2          # 0.30000000000000004
puts 0.1 + 0.2 == 0.3   # false
puts (0.1 + 0.2 - 0.3).abs < 1e-9 # compare with a tolerance instead

puts 3.7.floor  # 3
puts 3.2.ceil   # 4
puts 3.5.round  # 4
puts(-3.7.truncate) # -3: just drop the fraction
puts 3.14159.round(2) # 3.14

puts 1.0 / 0    # Infinity
puts (0.0 / 0).nan? # true: "not a number"
puts 1e3        # 1000.0: scientific notation

# 1.005 is really stored as 1.00499999999999989..., just under 1.005.
puts format("%.20f", 1.005)
puts format("%.2f", 1.005) # 1.00: format rounds the number as stored
puts 1.005.round(2)        # 1.01: round tries to undo the error, but it
                           # cannot do that for every number

# TRY IT: add 0.1 to itself ten times in a loop and compare the result to 1.0.
