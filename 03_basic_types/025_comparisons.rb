# 025: Comparing values
#
# `==` asks "same value?". `equal?` asks "the very same object?". `eql?` is a
# stricter ==, which also wants the same class, and is what hashes use for
# keys. `<=>` (the spaceship) answers -1, 0 or 1, and is what sorting uses.
#
# Run: ./run 25

p 1 == 1.0       # true: the same value
p 1.eql?(1.0)    # false: an Integer and a Float
p "a" == "a"     # true
p "a".equal?("a") # false: two separate strings

p 1 <=> 2        # -1
p 2 <=> 2        # 0
p 3 <=> 2        # 1
p "apple" <=> "banana" # -1: text compares letter by letter
p 1 <=> "one"    # nil: they cannot be compared

p 5.between?(1, 10) # true
p 15.clamp(1, 10)   # 10: forced into the range
p 1 != 2            # true

# p 1 < "2" # ERROR ArgumentError: comparison of Integer with String failed

# TRY IT: compare "Zebra" and "apple" with <=>. Capital letters come first.
