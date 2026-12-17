# Quiz 14: Blocks, procs and lambdas (lessons 148-158)
#
# Replace each `todo` with your own code, then run: ./quiz 14
# Check just one challenge, such as number 3: ./quiz 14 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Run the block n times, and produce nothing in particular. (Lesson 149)
def repeat(n)
  todo
end

# 2. Yield each element of the list together with its position, like
# each_with_index, without using each_with_index. (Lesson 149)
def each_indexed(list)
  todo
end

# 3. Produce a new list holding the block's result for each element, like
# map, without using map. (Lesson 149)
def my_map(list)
  todo
end

# 4. Produce the elements for which the block is truthy, without using
# select. (Lesson 149)
def my_select(list)
  todo
end

# 5. Produce the block's result for the value, or the value itself if there
# is no block. (Lesson 150)
def transform(value)
  todo
end

# 6. Yield the numbers from 1 to n that are multiples of 3. Without a block,
# produce an Enumerator for them. (Lesson 150)
def each_multiple_of_three(n)
  todo
end

# 7. Produce the block, kept as an object, so the caller can call it later.
# (Lesson 152)
def keep(&block)
  todo
end

# 8. Produce a proc that adds "!" to whatever text it is given. (Lesson 153)
def exclaimer
  todo
end

# 9. Produce a lambda that takes exactly two numbers and gives the larger.
# (Lesson 154)
def bigger
  todo
end

# 10. Produce the first word that starts with the letter, using return from
# inside an each block. Produce nil if there is none. (Lesson 155)
def first_starting_with(words, letter)
  todo
end

# 11. Produce a lambda that multiplies its argument by the factor. (Lesson
# 156)
def multiplier(factor)
  todo
end

# 12. Produce a lambda that adds its argument to a running total and gives
# the new total. Each call to accumulator starts at 0. (Lesson 156)
def accumulator
  todo
end

# 13. Produce the lengths of the words, using &:. (Lesson 157)
def lengths(words)
  todo
end

# 14. Turn the texts into integers, passing Integer as a method with &.
# (Lesson 157)
def to_integers(texts)
  todo
end

# 15. Produce a lambda that runs f and then g on the result. (Lesson 158)
def then_do(f, g)
  todo
end

# 16. Produce a lambda that takes the price only, from the two-argument
# lambda below, with the rate already given. Use curry. (Lesson 158)
TAX = ->(rate, price) { price + price * rate }

def with_rate(rate)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "repeat" do
  count = 0
  repeat(3) { count += 1 }
  assert_equal 3, count
end

check 2, "each_indexed" do
  seen = []
  each_indexed(%w[a b]) { |item, i| seen << "#{i}:#{item}" }
  assert_equal ["0:a", "1:b"], seen
end

check 3, "my_map" do
  assert_equal [2, 4, 6], my_map([1, 2, 3]) { |n| n * 2 }
  assert_equal [], my_map([]) { |n| n }
end

check 4, "my_select" do
  assert_equal [2, 4], my_select([1, 2, 3, 4]) { |n| n.even? }
end

check 5, "transform" do
  assert_equal 10, transform(5) { |n| n * 2 }
  assert_equal 5, transform(5)
end

check 6, "each_multiple_of_three" do
  seen = []
  each_multiple_of_three(10) { |n| seen << n }
  assert_equal [3, 6, 9], seen
  assert_equal [3, 6], each_multiple_of_three(7).to_a
end

check 7, "keep" do
  saved = keep { |x| x + 1 }
  assert_equal 2, saved.call(1)
end

check 8, "exclaimer" do
  assert_equal "hi!", exclaimer.call("hi")
  assert_equal ["a!", "b!"], %w[a b].map(&exclaimer)
end

check 9, "bigger" do
  assert_equal 5, bigger.call(5, 2)
  assert_equal 7, bigger.call(3, 7)
  assert bigger.lambda?, "it should be a lambda"
  assert_raises(ArgumentError) { bigger.call(1) }
end

check 10, "first_starting_with" do
  assert_equal "banana", first_starting_with(%w[apple banana blueberry], "b")
  assert_nil first_starting_with(%w[apple], "z")
end

check 11, "multiplier" do
  assert_equal 15, multiplier(3).call(5)
  assert_equal [2, 4], [1, 2].map(&multiplier(2))
end

check 12, "accumulator" do
  a = accumulator
  b = accumulator
  assert_equal 5, a.call(5)
  assert_equal 8, a.call(3)
  assert_equal 1, b.call(1)
end

check 13, "lengths" do
  assert_equal [2, 3], lengths(%w[hi you])
end

check 14, "to_integers" do
  assert_equal [1, 22], to_integers(%w[1 22])
  assert_raises(ArgumentError) { to_integers(["x"]) }
end

check 15, "then_do" do
  add_one = ->(x) { x + 1 }
  double = ->(x) { x * 2 }
  assert_equal 8, then_do(add_one, double).call(3)
  assert_equal 7, then_do(double, add_one).call(3)
end

check 16, "with_rate" do
  assert_in_delta 120.0, with_rate(0.2).call(100)
  assert_in_delta 55.0, with_rate(0.1).call(50)
end
