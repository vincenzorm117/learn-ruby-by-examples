# 055: Small values are shared
#
# Small integers, symbols, nil, true and false are not built as separate
# objects. There is exactly one 5 and one :name in a program, so every 5 is
# the same object. That is fine, because they can never be changed.
#
# Run: ./run 55

a = 5
b = 5
p a.equal?(b)           # true: the same object
p :name.equal?(:name)   # true
p nil.object_id         # always the same small number

# Strings are different: each literal builds a new string (unless the file
# has the frozen_string_literal comment from lesson 054).
p "text".equal?("text") # false

# Large integers and floats may be separate objects, but they are frozen, so
# you can never tell by changing one.
big1 = 2**100
big2 = 2**100
p big1 == big2          # true
p big1.frozen?          # true

# TRY IT: compare 1.5.equal?(1.5) and (2**100).equal?(2**100).
