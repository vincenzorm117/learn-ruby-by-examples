# 094: Patterns in a single line
#
# `value in pattern` answers true or false, so it works in an if. `value =>
# pattern` takes the value apart and raises NoMatchingPatternError if it does
# not fit, which makes it a strict form of parallel assignment.
#
# Run: ./run 94

config = { db: { host: "localhost", port: 5432 } }

if config in { db: { port: Integer } }
  puts "the port is set"
end

p((5 in String)) # false: the extra parentheses are needed here

config => { db: { host:, port: } }
puts "connecting to #{host}:#{port}"

point = [3, 4]
point => [x, y]
puts x + y

# { db: {} } => { db: { host: } } # ERROR NoMatchingPatternKeyError: key not found: :host

# TRY IT: use `in` to check that a list contains only integers: list in
# [Integer, *] checks only the first. How would you check them all?
