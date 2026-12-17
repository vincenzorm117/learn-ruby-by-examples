# 149: Writing methods that take a block
#
# Any method can be given a block. Inside the method, `yield` runs it, passing
# any arguments you list, and gives back the block's value. You can yield as
# many times as you like.
#
# Run: ./run 149

def twice
  yield
  yield
end

twice { puts "hello" }

def each_pair_of(list)
  index = 0
  while index < list.size - 1
    yield list[index], list[index + 1]
    index += 1
  end
end

each_pair_of([1, 4, 9, 16]) { |a, b| puts "#{a} -> #{b}: up #{b - a}" }

def measure
  started = Time.now
  result = yield # the block's value
  puts "took #{(Time.now - started).round(3)}s"
  result
end

p measure { (1..1_000_000).sum }

# twice # ERROR LocalJumpError: no block given (yield)

# TRY IT: write `my_map(list)` that yields each element and collects the
# results, like map.
