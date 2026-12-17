# Worked answers for quiz 14: Blocks, procs and lambdas
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Run the block n times, and produce nothing in particular. (Lesson 149)
def repeat(n)
  n.times { yield }
end

# 2. Yield each element of the list together with its position, like
# each_with_index, without using each_with_index. (Lesson 149)
def each_indexed(list)
  index = 0
  while index < list.size
    yield list[index], index
    index += 1
  end
end

# 3. Produce a new list holding the block's result for each element, like
# map, without using map. (Lesson 149)
def my_map(list)
  result = []
  list.each { |item| result << yield(item) }
  result
end

# 4. Produce the elements for which the block is truthy, without using
# select. (Lesson 149)
def my_select(list)
  result = []
  list.each { |item| result << item if yield(item) }
  result
end

# 5. Produce the block's result for the value, or the value itself if there
# is no block. (Lesson 150)
def transform(value)
  block_given? ? yield(value) : value
end

# 6. Yield the numbers from 1 to n that are multiples of 3. Without a block,
# produce an Enumerator for them. (Lesson 150)
def each_multiple_of_three(n)
  return enum_for(:each_multiple_of_three, n) unless block_given?

  (1..n).each { |i| yield i if (i % 3).zero? }
end

# 7. Produce the block, kept as an object, so the caller can call it later.
# (Lesson 152)
def keep(&block)
  block
end

# 8. Produce a proc that adds "!" to whatever text it is given. (Lesson 153)
def exclaimer
  proc { |text| "#{text}!" }
end

# 9. Produce a lambda that takes exactly two numbers and gives the larger.
# (Lesson 154)
def bigger
  ->(a, b) { a > b ? a : b }
end

# 10. Produce the first word that starts with the letter, using return from
# inside an each block. Produce nil if there is none. (Lesson 155)
def first_starting_with(words, letter)
  words.each { |word| return word if word.start_with?(letter) }
  nil
end

# 11. Produce a lambda that multiplies its argument by the factor. (Lesson
# 156)
def multiplier(factor)
  ->(x) { x * factor }
end

# 12. Produce a lambda that adds its argument to a running total and gives
# the new total. Each call to accumulator starts at 0. (Lesson 156)
def accumulator
  total = 0
  ->(x) { total += x }
end

# 13. Produce the lengths of the words, using &:. (Lesson 157)
def lengths(words)
  words.map(&:length)
end

# 14. Turn the texts into integers, passing Integer as a method with &.
# (Lesson 157)
def to_integers(texts)
  texts.map(&method(:Integer))
end

# 15. Produce a lambda that runs f and then g on the result. (Lesson 158)
def then_do(f, g)
  f >> g
end

# 16. Produce a lambda that takes the price only, from the two-argument
# lambda below, with the rate already given. Use curry. (Lesson 158)
TAX = ->(rate, price) { price + price * rate }

def with_rate(rate)
  TAX.curry[rate]
end
