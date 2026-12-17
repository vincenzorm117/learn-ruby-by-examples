# 097: Sorting
#
# `sort` orders elements with `<=>`. To sort by something else, `sort_by`
# takes a block giving the key for each element. `min_by` and `max_by` find
# the smallest or largest by a key, without sorting everything.
#
# Run: ./run 97

p [5, 2, 9, 1].sort          # [1, 2, 5, 9]
p [5, 2, 9, 1].sort.reverse  # [9, 5, 2, 1]
p %w[pear Fig apple].sort    # ["Fig", "apple", "pear"]: capitals first

words = %w[banana kiwi apple fig]
p words.sort_by(&:length)    # shortest first
p words.sort_by { |w| [-w.length, w] } # longest first, then A to Z
p words.min_by(&:length)     # "fig"
p words.max_by(2, &:length)  # the two longest
p words.minmax               # ["apple", "kiwi"]

people = [{ name: "Ada", age: 36 }, { name: "Tim", age: 9 }, { name: "Bo", age: 36 }]
p people.sort_by { |person| person[:age] }.map { |person| person[:name] }

# sort with a block compares two elements yourself, with <=>.
p [5, 2, 9].sort { |a, b| b <=> a } # [9, 5, 2]

# TRY IT: sort the words by their last letter.
