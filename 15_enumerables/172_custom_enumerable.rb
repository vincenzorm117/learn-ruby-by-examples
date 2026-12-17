# 172: A collection of your own, done properly
#
# A good Ruby collection includes Enumerable, defines each (lesson 131), and
# gives back an Enumerator when each is called without a block (lesson 150),
# so that external iteration with next also works.
#
# Run: ./run 172

class NumberRange
  include Enumerable

  def initialize(first, last, step: 1)
    @first = first
    @last = last
    @step = step
  end

  def each
    return enum_for(:each) { size } unless block_given? # the block tells size

    value = @first
    while value <= @last
      yield value
      value += @step
    end
    self
  end

  def size = ((@last - @first) / @step) + 1
end

evens = NumberRange.new(0, 10, step: 2)
p evens.to_a
p evens.map { it * 10 }
p evens.each_slice(2).to_a
p evens.sum, evens.max, evens.include?(4)
p evens.lazy.select { it > 4 }.first(2)

enum = evens.each
p enum.next, enum.next
p enum.size # 6, from the block given to enum_for

# TRY IT: give NumberRange a `reverse_each` that counts down.
