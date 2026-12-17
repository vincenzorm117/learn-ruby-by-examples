# 060: Looping over an array
#
# `each` runs a block once for each element. `each_with_index` also passes the
# position. `map` runs a block for each element and collects the results into
# a new array, which is the most common thing to do with a list.
#
# Run: ./run 60

fruits = %w[apple banana cherry]

fruits.each { |fruit| puts fruit }

fruits.each_with_index do |fruit, i|
  puts "#{i + 1}. #{fruit}"
end

lengths = fruits.map { |fruit| fruit.length }
p lengths # [5, 6, 6]

shouted = fruits.map(&:upcase) # short for { |f| f.upcase }: lesson 157
p shouted

# select keeps the elements for which the block is truthy.
p fruits.select { |fruit| fruit.include?("an") }

# TRY IT: use map to turn [1, 2, 3] into ["1!", "2!", "3!"].
