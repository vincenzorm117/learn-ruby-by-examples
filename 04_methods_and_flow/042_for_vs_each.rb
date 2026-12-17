# 042: for loops, and why Ruby code uses each
#
# Ruby has a `for` loop, but you will rarely see it. `for` is a thin layer on
# top of `each`, and its loop variable stays around after the loop ends.
# `each` keeps the variable inside the block, which is tidier.
#
# Run: ./run 42

for i in 1..3
  puts "for: #{i}"
end
puts "after for, i is still #{i}"

(1..3).each do |j|
  puts "each: #{j}"
end
# puts j # ERROR NameError: undefined local variable or method 'j'

# TRY IT: loop over ["red", "green"] with for, then with each.
