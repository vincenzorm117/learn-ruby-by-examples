# 089: Extra conditions with if and unless
#
# After a pattern, `if condition` (or `unless`) adds a test that may use the
# names the pattern captured. The branch only runs if both the pattern
# matches and the condition holds.
#
# Run: ./run 89

def describe(point)
  case point
  in [0, 0] then "the origin"
  in [x, y] if x == y then "on the diagonal at #{x}"
  in [x, _] if x.negative? then "left of the y axis"
  in [x, y] unless y.zero? then "somewhere at #{x}, #{y}"
  in [_, _] then "on the x axis"
  end
end

puts describe([0, 0])
puts describe([3, 3])
puts describe([-2, 5])
puts describe([4, 1])
puts describe([4, 0])

# TRY IT: add a branch for points where x + y is 10.
