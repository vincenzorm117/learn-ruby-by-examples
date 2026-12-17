# 017: Integers never overflow
#
# Ruby has one whole-number class, Integer. There are no sizes to choose, as
# with i32 or u64 in other languages. When a number gets too big for one
# machine word, Ruby quietly switches to as many words as it needs.
#
# Run: ./run 17

small = 42
huge = 2**100

puts small
puts huge
puts small.class # Integer
puts huge.class  # Integer, too

# Big numbers work with every operator, just more slowly.
puts huge * huge
puts (1..30).reduce(:*) # 30 factorial: lesson 162 explains reduce

# TRY IT: print 2**1000. How many digits does it have? Hint: .to_s.length
