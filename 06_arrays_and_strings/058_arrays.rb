# 058: Arrays
#
# An Array is an ordered list of objects, written in square brackets. It grows
# and shrinks as needed, and can hold any mix of types. Positions, called
# indexes, start at 0.
#
# Run: ./run 58

primes = [2, 3, 5, 7]
mixed = [1, "two", :three, nil, [4, 5]]
empty = []

p primes[0]      # 2
p primes.first   # 2
p primes.last    # 7
p primes.size    # 4
p empty.empty?   # true
p mixed.length   # 5: length and size are the same

p primes.include?(5) # true
p primes.index(5)    # 2

# %w makes a list of words, and %i a list of symbols, without all the quotes.
p %w[red green blue]
p %i[small medium large]

# TRY IT: make an array of your three favourite foods and print the second.
