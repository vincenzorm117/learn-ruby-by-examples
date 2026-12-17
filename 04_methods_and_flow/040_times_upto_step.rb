# 040: Counting with times, upto, downto and step
#
# Integers can count for you. `5.times` runs code five times, counting from 0.
# `upto` and `downto` count between two numbers, and `step` counts in jumps.
# The number goes to the block in |vertical bars|.
#
# Run: ./run 40

3.times { |i| puts "times: #{i}" }

1.upto(3) { |i| print i, " " }
puts

3.downto(1) { |i| print i, " " }
puts

0.step(10, 5) { |i| print i, " " }
puts

1.0.step(2.0, 0.5) { |x| print x, " " }
puts

# Multi-line code uses do ... end instead of braces.
2.times do |i|
  square = i * i
  puts "#{i} squared is #{square}"
end

# TRY IT: print a countdown from 10 to 0 in steps of 2.
