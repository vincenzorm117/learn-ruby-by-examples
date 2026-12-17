# 038: while and until
#
# `while` repeats code as long as a condition is truthy. `until` repeats until
# it becomes truthy. Both work as modifiers at the end of a line too.
#
# Run: ./run 38

count = 3
while count > 0
  puts "#{count}..."
  count -= 1
end
puts "liftoff!"

n = 1
until n > 100
  n *= 2
end
puts n # 128

n = 1
n *= 3 while n < 50
puts n # 81

# TRY IT: print the powers of 2 below 1000 with a while loop.
