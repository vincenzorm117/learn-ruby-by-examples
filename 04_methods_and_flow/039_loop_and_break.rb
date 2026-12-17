# 039: loop and break
#
# `loop do ... end` repeats forever, until `break` stops it. `break` can hand
# a value back, which becomes the value of the whole loop.
#
# Run: ./run 39

attempts = 0
loop do
  attempts += 1
  puts "attempt #{attempts}"
  break if attempts == 3
end

# Find the first square number above 50.
n = 0
square = loop do
  n += 1
  break n * n if n * n > 50
end
puts square # 64

# break works in while loops too.
i = 0
while true
  i += 1
  break if i > 4
end
puts i

# TRY IT: find the first power of 3 above 1000 with loop and break.
