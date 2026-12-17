# 163: Counting along, and building a result
#
# `each_with_index` passes the position as well. `with_index` adds a
# position to any other method, and can start counting from any number.
# `each_with_object` passes the same object, such as a hash, to every round,
# and gives it back at the end.
#
# Run: ./run 163

fruits = %w[apple banana cherry]

fruits.each_with_index { |fruit, i| puts "#{i}: #{fruit}" }
p fruits.map.with_index(1) { |fruit, n| "#{n}. #{fruit}" }
p fruits.select.with_index { |_fruit, i| i.even? }

index = fruits.each_with_object({}) do |fruit, result|
  result[fruit[0]] = fruit
end
p index

p fruits.each_with_index.to_h # {"apple" => 0, ...}

# TRY IT: number the fruits from 10 with each.with_index(10).
