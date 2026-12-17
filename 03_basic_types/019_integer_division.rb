# 019: Integer division and remainder
#
# Dividing two integers gives an integer, with the fraction thrown away. Ruby
# always rounds down, toward minus infinity, so -7 / 2 is -4, not -3. The
# remainder `%` has the same sign as the divisor, which makes it handy for
# wrapping around.
#
# Run: ./run 19

puts 7 / 2      # 3
puts(-7 / 2)    # -4
puts 7 % 3      # 1
puts(-7 % 3)    # 2: always between 0 and 2 for a divisor of 3

p 7.divmod(2)   # [3, 1]: quotient and remainder together
puts 7.fdiv(2)  # 3.5: divide as decimals
puts 7 / 2.0    # 3.5: one decimal is enough
puts 7.remainder(-3) # 1: like % in C, with the sign of the left side

puts 10.ceildiv(3) # 4: divide, rounding up

# puts 1 / 0 # ERROR ZeroDivisionError: divided by 0

# TRY IT: what day of the week is it 100 days after a Wednesday? Number the
# days 0 to 6 and use %.
