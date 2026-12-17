# 051: Copying objects with dup and clone
#
# To change an object without affecting other names for it, copy it first.
# `dup` and `clone` both make a new object with the same contents. The
# difference: `clone` also copies frozenness (lesson 053), and `dup` does not.
#
# Run: ./run 51

original = "hello"
copy = original.dup
copy << " world"
p original # "hello": untouched
p copy

frozen = "fixed".freeze
p frozen.dup.frozen?   # false: dup gives a changeable copy
p frozen.clone.frozen? # true

list = [3, 1, 2]
sorted = list.dup.sort! # sort! sorts in place, but on the copy
p list, sorted

# TRY IT: what does `frozen.clone(freeze: false).frozen?` give?
