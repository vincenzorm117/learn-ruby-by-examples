# 162: Combining everything into one value
#
# `sum` adds the elements up. `reduce` (also called `inject`) is the general
# form: it carries a running value through the list, and the block combines
# it with each element. Give a starting value, or it starts with the first
# element.
#
# Run: ./run 162

numbers = [3, 5, 2, 8]

p numbers.sum                      # 18
p numbers.sum { it * 2 }           # 36
p numbers.reduce(:+)               # 18
p numbers.reduce(1, :*)            # 240: the product
p numbers.reduce { |biggest, n| n > biggest ? n : biggest } # 8

# A running value that is not a number: count letters into a hash.
counts = "hello".each_char.reduce(Hash.new(0)) do |acc, char|
  acc[char] += 1
  acc # the block's value becomes the next acc
end
p counts

# Floats add up with less error with sum than with reduce(:+).
p(([0.1] * 10).sum, ([0.1] * 10).reduce(:+)) # 1.0, 0.9999999999999999

p [].sum         # 0
p [].reduce(:+)  # nil: nothing to start with

# TRY IT: use reduce to join words into one string, with spaces.
