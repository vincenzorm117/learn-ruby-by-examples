# 043: next: skipping to the next round
#
# `next` ends this round of a loop or block early and goes on to the next
# one. In a block, `next value` also hands back that value for this round,
# which is what map collects (lesson 060).
#
# Run: ./run 43

(1..10).each do |i|
  next if i.even?

  print i, " "
end
puts

labels = [1, 2, 3, 4].map do |n|
  next "even" if n.even?

  "odd"
end
p labels

# TRY IT: print the numbers from 1 to 20, skipping the multiples of 3.
