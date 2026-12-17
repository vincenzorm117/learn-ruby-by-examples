# 154: Lambdas
#
# A lambda is a strict kind of Proc, written `->(x) { ... }`. It checks its
# number of arguments like a method does. Lambdas are the usual choice for
# small functions stored in variables, hashes and constants.
#
# Run: ./run 154

square = ->(x) { x * x }
add = ->(a, b = 0) { a + b }
greet = -> { "hello" }

p square.call(4)
p square.(5)
p add.call(1, 2), add.call(1)
p greet.call
p square.lambda? # true

# square.call(1, 2) # ERROR ArgumentError: wrong number of arguments (given 2, expected 1)

OPERATIONS = {
  "+" => ->(a, b) { a + b },
  "-" => ->(a, b) { a - b },
  "*" => ->(a, b) { a * b }
}.freeze

p OPERATIONS["*"].call(6, 7)
p OPERATIONS.map { |symbol, operation| "4 #{symbol} 2 = #{operation.(4, 2)}" }

# Multi-line lambdas use do ... end, or braces.
describe = lambda do |n|
  n.even? ? "even" : "odd"
end
p describe.call(3)

# TRY IT: add "/" and "**" to OPERATIONS.
