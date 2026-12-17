# 057: The shared object trap
#
# Because a name refers to an object, some shortcuts share one object where
# you meant to have several. `Array.new(3, [])` makes a list holding the same
# empty list three times. Use a block to build a new object for each place.
#
# Run: ./run 57

rows = Array.new(3, [])
rows[0] << "x"
p rows # [["x"], ["x"], ["x"]]: one list, three times

rows = Array.new(3) { [] } # the block runs once for each element
rows[0] << "x"
p rows # [["x"], [], []]

# The same trap with a hash's default value. Lesson 100 shows the fix.
groups = Hash.new([])
groups[:a] << 1
p groups[:b] # [1]: every missing key shares the same default list

# TRY IT: make a 3 by 3 grid of zeros with Array.new(3) { Array.new(3, 0) },
# and set one cell. Why is it fine to share 0?
