# 046: One-line methods
#
# A method whose body is a single expression can be written on one line with
# `=` and no `end`. This "endless" form suits short calculations. Use the
# usual form for anything longer.
#
# Run: ./run 46

def square(n) = n * n
def greeting(name) = "Hello, #{name}!"
def adult?(age) = age >= 18

puts square(9)
puts greeting("Ada")
p adult?(12)

# The body may still be a longer expression, but keep it readable.
def describe(n) = n.even? ? "even" : "odd"
puts describe(7)

# TRY IT: write a one-line method cube(n), and one that turns Celsius into
# Fahrenheit (c * 9 / 5.0 + 32).
