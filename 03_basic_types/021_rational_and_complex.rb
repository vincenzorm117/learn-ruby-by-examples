# 021: Exact fractions with Rational
#
# When floats are not exact enough, use Rational: a fraction of two integers,
# kept exactly. Write one with an `r` after the number. Ruby also has Complex
# numbers, written with an `i`.
#
# Run: ./run 21

third = 1/3r
p third                  # (1/3)
p third + third + third  # (1/1): exactly one
p 0.1r + 0.2r == 0.3r    # true, unlike with floats

p Rational(3, 6)         # (1/2): always kept in lowest terms
p third.to_f             # 0.3333333333333333
p 0.75.to_r              # (3/4)

# Mixing kinds: an Integer and a Rational give a Rational, and a Float wins
# over both.
p 2 + third              # (7/3)
p 0.5 + third            # 0.8333333333333333

p Complex(1, 2) * Complex(1, -2) # (5+0i)
p 2i * 2i                # (-4+0i)

# TRY IT: add 1/10r to itself ten times and compare the result to 1.
