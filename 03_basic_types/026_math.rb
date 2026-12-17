# 026: Arithmetic and the Math module
#
# The usual operators work, with `**` for powers. Integers have useful
# methods of their own, and the Math module holds the rest: square roots,
# trigonometry and logarithms.
#
# Run: ./run 26

p 2**10          # 1024
p 2**-1          # (1/2): a negative power gives a Rational
p(-7.abs)        # 7
p 12.gcd(18)     # 6
p 4.lcm(6)       # 12
p 10.pow(3, 7)   # 6: 10**3 % 7, computed quickly
p 7.even?        # false
p 7.odd?         # true
p 0.zero?        # true

p Math.sqrt(16)  # 4.0
p Integer.sqrt(17) # 4: the whole part, exactly
p Math::PI.round(5)
p Math.hypot(3, 4) # 5.0
p Math.log10(1000) # 3.0

p [3, 1, 2].sum  # 6
p 3.14.truncate  # 3

# TRY IT: is 2**64 + 1 even? Is 97 a factor of 2**48 - 1?
