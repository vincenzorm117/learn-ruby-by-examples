# 006: Width and alignment
#
# `format` builds text from a template, like C's printf. `%s` takes text, `%d`
# a whole number, and a width between them pads with spaces: `%8s` pads on
# the left, `%-8s` on the right. Strings also have ljust, rjust and center.
#
# Run: ./run 6

puts format("[%8s]", "right")
puts format("[%-8s]", "left")
puts format("[%5d]", 42)
puts format("[%05d]", 42)   # pad with zeros

puts "[" + "mid".center(9, "-") + "]"
puts "[" + "tea".ljust(6, ".") + "]"
puts "[" + "7".rjust(3, "0") + "]"

# A small table, with each column a fixed width.
[["apples", 3], ["kiwis", 12]].each do |fruit, count|
  puts format("%-8s%4d", fruit, count)
end

# printf is format and print in one.
printf("%s has %d letters\n", "Ruby", 4)

# TRY IT: change the width 8 to 3 in the first line. Does format cut the text?
