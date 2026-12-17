# 052: Shallow and deep copies
#
# `dup` copies only the outer object. A list of strings gets a new list,
# holding the same strings. Changing one of those strings shows in both
# lists. A deep copy copies the objects inside too.
#
# Run: ./run 52

names = [+"ada", +"bob"] # + makes changeable strings: lesson 054
copy = names.dup

copy << "cy"        # changes only the copy's list
copy[0].upcase!     # changes a string both lists share
p names             # ["ADA", "bob"]
p copy              # ["ADA", "bob", "cy"]

# A deep copy, by copying each element as well.
grid = [[1, 2], [3, 4]]
deep = grid.map(&:dup) # &:dup calls dup on each row: lesson 157
deep[0][0] = 99
p grid # [[1, 2], [3, 4]]

# Marshal can deep-copy most plain data, however deeply nested.
nested = { list: [{ name: "x" }] }
deep_nested = Marshal.load(Marshal.dump(nested))
deep_nested[:list][0][:name] = "y"
p nested

# TRY IT: use grid.dup instead of grid.map(&:dup). What changes?
