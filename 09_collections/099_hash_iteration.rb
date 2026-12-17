# 099: Looping over a hash
#
# `each` gives each key and value. Hashes remember the order keys were added
# in. Many list methods work too, and `to_h`, `transform_values`, `filter_map`
# and friends build new hashes.
#
# Run: ./run 99

prices = { apple: 0.5, bread: 2.25, cheese: 7.0 }

prices.each do |item, price|
  puts format("%-8s %5.2f", item, price)
end

p prices.sum { |_item, price| price }
p prices.select { |_item, price| price > 1 }   # still a hash
p prices.map { |item, price| "#{item}: #{price}" } # an array
p prices.transform_values { |price| price * 2 }
p prices.to_h { |item, price| [item.to_s.upcase, price] }
p prices.min_by { |_item, price| price }       # [:apple, 0.5]
p prices.sort_by { |_item, price| -price }.to_h
p prices.any? { |_item, price| price > 5 }

# TRY IT: give everything over 2.00 a 10% discount with transform_values.
