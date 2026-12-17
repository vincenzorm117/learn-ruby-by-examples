# 059: Reading elements by position
#
# A negative index counts from the end: -1 is the last element. Reading past
# either end gives nil rather than an error. When a missing element is a
# mistake, `fetch` raises an error instead, or gives a default you choose.
#
# Run: ./run 59

letters = %w[a b c d e]

p letters[-1]  # "e"
p letters[-2]  # "d"
p letters[10]  # nil

p letters.fetch(1)        # "b"
p letters.fetch(10, "?")  # "?"

# p letters.fetch(10) # ERROR IndexError: index 10 outside of array bounds: -5...5

# dig reaches into nested arrays, and stops with nil at a missing level.
grid = [[1, 2], [3, 4]]
p grid[1][0]       # 3
p grid.dig(1, 0)   # 3
p grid.dig(5, 0)   # nil, where grid[5][0] would fail

# p grid[5][0] # ERROR NoMethodError: undefined method '[]' for nil

# TRY IT: print letters.values_at(0, 2, 4).
