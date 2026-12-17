# 103: Set: unique values
#
# A Set holds each value at most once, and checking whether it holds a value
# is fast however large it grows. It has the operations of a mathematical
# set: union, intersection and difference.
#
# Run: ./run 103

seen = Set.new
[3, 1, 3, 2, 1].each { |n| seen << n }
p seen          # Set[3, 1, 2]
p seen.size     # 3
p seen.include?(2) # true

a = Set[1, 2, 3]
b = Set[2, 3, 4]
p a | b         # union
p a & b         # intersection
p a - b         # difference
p a ^ b         # in one but not both
p Set[1, 2].subset?(a) # true

p [1, 2, 2, 3].to_set
p %w[b a c].to_set.sort # a set has no order to rely on: sort to get a list

# add? gives nil if the value was already there, which spots duplicates.
p seen.add?(1) # nil
p seen.add?(9).nil? # false: 9 was new

# TRY IT: find the letters that appear in both "ruby" and "rust".
