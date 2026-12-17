# 164: zip, product and transpose
#
# `zip` pairs up elements from several lists by position. `product` makes
# every combination. `transpose` swaps the rows and columns of a grid.
#
# Run: ./run 164

names = %w[ada tim bo]
ages = [36, 9, 15]

p names.zip(ages)          # [["ada", 36], ["tim", 9], ["bo", 15]]
p names.zip(ages).to_h
names.zip(ages) { |name, age| puts "#{name}: #{age}" }

p [1, 2].zip([3]) # [[1, 3], [2, nil]]: missing elements are nil

p %w[S M L].product(%w[red blue])

grid = [[1, 2, 3], [4, 5, 6]]
p grid.transpose  # [[1, 4], [2, 5], [3, 6]]

# Adding two lists element by element.
p [1, 2, 3].zip([10, 20, 30]).map(&:sum)

# TRY IT: use product to list every pair of dice that adds up to 7.
