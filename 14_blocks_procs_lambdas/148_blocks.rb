# 148: Blocks
#
# A block is a chunk of code passed to a method call, between braces or
# between do and end. The method decides when to run it, how often, and with
# what arguments. Braces are used for one-liners and do ... end for longer
# blocks. Each method call takes at most one block.
#
# Run: ./run 148

3.times { puts "hip hip hooray" }

[1, 2, 3].each do |n|
  square = n * n
  puts "#{n} squared is #{square}"
end

# The method gives back whatever it likes. map gives the block's results.
p %w[a b c].map { |letter| letter.upcase }

# File.open runs the block with the open file, then closes it for you.
File.open(__FILE__) { |file| puts "first line: #{file.readline}" }

# TRY IT: run `5.downto(1) { |i| print i }` and `["x"].cycle.first(3)`.
