# 167: Smallest, largest and ordered
#
# `min` and `max` compare elements directly, and `min_by` and `max_by`
# compare by a key from the block. `minmax` gives both at once. All of them
# take a count to give several. `sort_by` orders by a key, and `sum` adds.
#
# Run: ./run 167

cities = { "Oslo" => 709_000, "Bergen" => 291_000, "Tromsø" => 78_000 }

p cities.max_by { |_city, people| people }      # ["Oslo", 709000]
p cities.min_by(2) { |_city, people| people }.map(&:first)
p cities.keys.minmax                            # by name
p cities.keys.minmax_by(&:length)
p cities.sort_by { |_city, people| -people }.map(&:first)
p cities.sum { |_city, people| people }

words = %w[pear fig banana kiwi]
p words.max(2)
p words.sort_by { [it.length, it] } # by length, then by name for ties
p words.uniq(&:length)              # the first word of each length

# TRY IT: find the shortest and longest word in one call to minmax_by.
