# 160: map, select and reject
#
# `map` transforms every element. `select` (also called `filter`) keeps the
# elements for which the block is truthy, and `reject` drops them. Chain them
# to build up a result step by step.
#
# Run: ./run 160

numbers = (1..10)

p numbers.map { it * it }
p numbers.select(&:even?)
p numbers.reject(&:even?)
p numbers.filter { it > 7 }

words = %w[apple Banana cherry date Elderberry fig]
p words.select { it.length > 4 }.map(&:downcase).sort

# On a hash, select and reject give a hash, and map gives an array.
ages = { ada: 36, tim: 9, bo: 15 }
p ages.select { |_name, age| age >= 15 }
p ages.map { |name, age| "#{name}=#{age}" }

# The ! versions change an array in place.
list = [1, 2, 3, 4]
list.select!(&:odd?)
p list

# TRY IT: from 1..50, keep the multiples of 7 and give their squares.
