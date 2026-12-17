# 168: Working on groups of neighbours
#
# `each_slice(n)` cuts a list into pieces of n. `each_cons(n)` slides a
# window of n along it. `chunk_while` and `slice_when` split it wherever the
# relation between two neighbours changes.
#
# Run: ./run 168

p (1..7).each_slice(3).to_a   # [[1, 2, 3], [4, 5, 6], [7]]
p (1..5).each_cons(2).to_a    # [[1, 2], [2, 3], [3, 4], [4, 5]]

temperatures = [12, 14, 13, 17, 21]
p temperatures.each_cons(2).map { |a, b| b - a } # day-to-day changes

# Runs of consecutive numbers.
p [1, 2, 3, 7, 8, 10].chunk_while { |a, b| b == a + 1 }
                       .map { it.size > 1 ? "#{it.first}-#{it.last}" : it.first.to_s }

# Split where the sign changes.
p [3, 5, -1, -4, 2].slice_when { |a, b| (a <=> 0) != (b <=> 0) }.to_a

# chunk groups neighbours with the same key.
p %w[apple avocado banana blueberry apricot].chunk { it[0] }.to_a

# TRY IT: split a sentence's words into lines of at most 3 words each.
