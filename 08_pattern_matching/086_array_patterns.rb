# 086: Matching arrays
#
# `[a, b]` matches an array of exactly two elements, and names them. Inside,
# each position can be any pattern: a value, a class or another array. `*rest`
# matches any number of remaining elements.
#
# Run: ./run 86

def describe(list)
  case list
  in [] then "empty"
  in [x] then "just #{x}"
  in [0, y] then "a pair starting with zero, then #{y}"
  in [Integer => a, Integer => b] then "two integers adding to #{a + b}"
  in [first, *rest] then "#{first}, then #{rest.size} more"
  end
end

puts describe([])
puts describe([7])
puts describe([0, 5])
puts describe([3, 4])
puts describe(["a", "b"])
puts describe([1, 2, 3, 4])

# Patterns can nest.
case [[1, 2], [3, 4]]
in [[a, _], [_, d]]
  puts "corners: #{a} and #{d}" # _ ignores a position
end

# TRY IT: add a pattern for a list whose last element is 0: [*, 0].
