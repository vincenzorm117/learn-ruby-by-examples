# 028: Ranges
#
# `1..5` is a range from 1 to 5, including 5. `1...5` has three dots and
# leaves out the end. A range is a value of its own, which you can store,
# test for membership, and turn into a list. Ranges of letters work too.
#
# Run: ./run 28

p (1..5).to_a    # [1, 2, 3, 4, 5]
p (1...5).to_a   # [1, 2, 3, 4]
p ("a".."e").to_a

teens = 13..19
p teens.include?(15) # true
p teens.cover?(20)   # false
p teens.min, teens.max, teens.size
p teens.sum

# A range can leave out an end. This is used for "everything from here".
adults = (18..) # the parentheses show where the range ends
p adults.include?(90) # true
p (..0).include?(-5) # true

# Ranges of decimals can test membership, but cannot be listed.
p (0.0..1.0).include?(0.5) # true

# TRY IT: print (1..20).step(5).to_a and ('a'..'zz').count.
