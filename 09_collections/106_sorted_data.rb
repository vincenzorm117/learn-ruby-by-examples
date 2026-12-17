# 106: Keeping data sorted
#
# Ruby has no built-in sorted map. A hash keeps the order keys were added in,
# so sort it when you need key order. For a list that stays sorted while you
# add to it, find the place with `bsearch_index` and insert there.
#
# Run: ./run 106

scores = { "cy" => 70, "ada" => 95, "bo" => 82 }
p scores.sort.to_h          # sorted by key
p scores.sort_by { |_name, score| score }.to_h # sorted by value
p scores.min_by { |name, _score| name } # the first key, in order

sorted = [10, 20, 30, 40]
new_value = 25
index = sorted.bsearch_index { |x| x >= new_value } || sorted.size
sorted.insert(index, new_value)
p sorted # [10, 20, 25, 30, 40]

# bsearch finds the first element where the block is true, in a sorted list,
# by halving the search each time.
p sorted.bsearch { |x| x >= 26 } # 30

# TRY IT: insert 5 and 50 into sorted the same way.
