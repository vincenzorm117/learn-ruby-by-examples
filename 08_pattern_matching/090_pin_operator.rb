# 090: Matching against a variable with ^
#
# A bare name in a pattern always captures. To compare against a variable's
# value instead, pin it with `^`. `^(expression)` pins any expression. A
# pinned name can also refer to something captured earlier in the pattern.
#
# Run: ./run 90

expected = 5

case 5
in ^expected then puts "got the expected value"
end

case 7
in expected then puts "a bare name captures: expected is now #{expected}"
end

limit = 10
case 15
in Integer => n if n > limit then puts "#{n} is over the limit"
end

case 20
in ^(limit * 2) then puts "exactly double the limit"
end

# Both elements the same: pin the first capture.
case [4, 4]
in [a, ^a] then puts "a matching pair of #{a}"
end

# TRY IT: change [4, 4] to [4, 5] and add another branch.
