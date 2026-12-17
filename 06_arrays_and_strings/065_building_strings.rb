# 065: Building up text
#
# `+` makes a new string each time. `<<` adds to an existing string, which is
# faster in a loop, but needs a string that can change (lesson 054). Often
# the clearest way is to collect the pieces in an array and `join` them.
#
# Run: ./run 65

greeting = "Hello" + ", " + "world"
p greeting

buffer = +"" # an empty string that may be changed
3.times { |i| buffer << "line #{i}\n" }
puts buffer

parts = ["one", "two", "three"]
p parts.join(", ")

# String#% is another way to call format (lesson 006).
p "%s scored %d" % ["Ada", 92]

# concat and prepend add at either end.
word = +"middle"
word.prepend("[")
word.concat("]")
p word

# TRY IT: build the text "1, 2, 3, 4, 5" from (1..5) with map and join.
