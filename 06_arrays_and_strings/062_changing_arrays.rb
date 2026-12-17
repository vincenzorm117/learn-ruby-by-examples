# 062: Adding and removing elements
#
# Arrays change in place. `push` (or `<<`) adds to the end and `pop` takes
# from the end. `unshift` and `shift` do the same at the front. `insert` and
# `delete_at` work at any position, and `delete` removes by value.
#
# Run: ./run 62

list = [1, 2, 3]
list << 4
list.push(5, 6)
p list         # [1, 2, 3, 4, 5, 6]

p list.pop     # 6
p list.shift   # 1
list.unshift(0)
p list         # [0, 2, 3, 4, 5]

list.insert(1, 1)
p list         # [0, 1, 2, 3, 4, 5]
list.delete_at(0)
list.delete(3) # every 3, wherever it is
p list         # [1, 2, 4, 5]

list[0] = 100      # replace one element
list[1..2] = [:a]  # replace a range with something else
p list             # [100, :a, 5]

list[6] = "far"    # writing past the end fills the gap with nil
p list

p [1, nil, 2, nil].compact # [1, 2]

# TRY IT: use pop and unshift to move the last element to the front.
