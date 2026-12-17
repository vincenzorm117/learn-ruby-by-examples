# 027: Bit operations
#
# `&` (and), `|` (or), `^` (exclusive or), `~` (not), `<<` and `>>` (shift)
# work on the binary digits of integers. `n[i]` reads a single bit.
#
# Run: ./run 27

a = 0b1100
b = 0b1010

puts format("%04b", a & b)  # 1000
puts format("%04b", a | b)  # 1110
puts format("%04b", a ^ b)  # 0110
puts 1 << 4                 # 16
puts 256 >> 2               # 64
puts ~5                     # -6: every bit flipped

# A set of flags stored in one number.
READ = 0b100
WRITE = 0b010
EXECUTE = 0b001
permissions = READ | WRITE
puts permissions & WRITE != 0   # true: the write flag is set
puts permissions & EXECUTE != 0 # false
puts permissions.allbits?(READ | WRITE) # true

puts 5[0]           # 1: the lowest bit of 0b101
puts 255.bit_length # 8

# TRY IT: turn the write flag off with `permissions & ~WRITE`.
