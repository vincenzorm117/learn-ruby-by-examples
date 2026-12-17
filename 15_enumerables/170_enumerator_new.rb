# 170: Making your own sequences
#
# `Enumerator.new` takes a block that pushes values out with `yielder <<
# value`. The block runs only as far as needed, so the sequence can be
# endless. `Enumerator.produce` makes a sequence where each value comes from
# the one before.
#
# Run: ./run 170

fibonacci = Enumerator.new do |yielder|
  a, b = 0, 1
  loop do
    yielder << a
    a, b = b, a + b
  end
end

p fibonacci.first(10)
p fibonacci.find { it > 1000 }
p fibonacci.take_while { it < 100 }.sum

powers = Enumerator.produce(1) { it * 2 }
p powers.take(8)

# Collatz: halve if even, else 3n + 1, until you reach 1.
p Enumerator.produce(6) { it.even? ? it / 2 : 3 * it + 1 }.take_while { it != 1 }

# TRY IT: make an Enumerator of the square numbers, and take the first 5.
