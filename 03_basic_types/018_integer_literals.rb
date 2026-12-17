# 018: Ways to write integers
#
# Underscores make long numbers easier to read, and Ruby ignores them.
# Prefixes write numbers in other bases: 0x for hexadecimal, 0b for binary and
# 0o for octal.
#
# Run: ./run 18

puts 1_000_000   # 1000000
puts 0xff        # 255
puts 0b1010      # 10
puts 0o17        # 15
puts(-12)        # parentheses keep the minus sign from looking like a
                 # subtraction from puts

# Going the other way: to_s with a base gives the digits as text.
puts 255.to_s(16) # ff
puts 10.to_s(2)   # 1010

# And digits gives the decimal digits, lowest first.
p 1234.digits     # [4, 3, 2, 1]

# puts 0b102 # ERROR SyntaxError: 2 is not a binary digit

# TRY IT: what does 017 print? A leading 0 means octal!
