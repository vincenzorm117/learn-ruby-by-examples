# 150: Making the block optional
#
# `block_given?` tells a method whether it was given a block, so it can do
# something sensible either way. Ruby's own each methods give back an
# Enumerator when called without a block (lesson 169). `enum_for` does that
# for your own methods.
#
# Run: ./run 150

def greet(name)
  if block_given?
    yield name
  else
    "Hello, #{name}"
  end
end

p greet("Ada")
p greet("Ada") { |n| "Yo, #{n}!" }

def each_even(limit)
  return enum_for(:each_even, limit) unless block_given?

  0.step(limit, 2) { |n| yield n }
end

each_even(6) { |n| print n, " " }
puts
p each_even(10).to_a             # works without a block
p each_even(10).map { |n| n * n } # and with every Enumerable method

# TRY IT: call [1, 2].each with no block, and print the result.
