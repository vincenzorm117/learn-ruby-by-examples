# 041: Looping over ranges
#
# Ranges have `each`, so they loop just like integers do. `step` takes every
# nth value, and `reverse_each` goes backwards. An endless range loops until
# you break.
#
# Run: ./run 41

(1..3).each { |i| puts "inclusive #{i}" }
(1...3).each { |i| puts "exclusive #{i}" }
("a".."c").each { |letter| print letter }
puts

(1..10).step(3) { |i| print i, " " } # 1 4 7 10
puts

(1..5).reverse_each { |i| print i, " " }
puts

(1..).each do |i|
  break if i * i > 30

  print i * i, " "
end
puts

# TRY IT: print every letter from "a" to "z", skipping every other one.
