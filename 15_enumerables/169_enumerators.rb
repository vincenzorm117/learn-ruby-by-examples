# 169: Enumerators: stepping through by hand
#
# Called without a block, each and its friends give back an Enumerator: an
# object that can produce the elements one at a time. `next` gives the next
# one, and raises StopIteration at the end. `loop` stops quietly on that
# error, which makes them work well together.
#
# Run: ./run 169

enum = [10, 20, 30].each
p enum.class # Enumerator
p enum.next  # 10
p enum.peek  # 20: look without moving on
p enum.next  # 20
p enum.next  # 30
# enum.next  # ERROR StopIteration: iteration reached an end

# Walk two lists side by side, at different speeds.
letters = %w[a b c].each
numbers = (1..).each
loop do
  print letters.next, numbers.next, numbers.next, " "
end
puts

# Enumerators also chain: map.with_index works because map without a block
# is an Enumerator.
p %w[x y].each_with_index.map { |letter, i| letter * (i + 1) }

# TRY IT: make an Enumerator with "hello".each_char and call next twice.
