# 044: Leaving nested loops with catch and throw
#
# `break` leaves only the innermost loop. To leave several at once, wrap them
# in `catch(:name) do ... end` and call `throw :name`. This is not about
# errors: it is simply a jump out to the end of the catch. A value passed to
# throw becomes the value of the catch.
#
# Run: ./run 44

grid = [
  [1, 2, 3],
  [4, 5, 6],
  [7, 8, 9]
]

found = catch(:found) do
  grid.each_with_index do |row, r|
    row.each_with_index do |value, c|
      throw :found, [r, c] if value == 5
    end
  end
  nil # the value if nothing was thrown
end

p found # [1, 1]

# Often a method with return is clearer: return leaves every loop at once.
def find(grid, target)
  grid.each_with_index do |row, r|
    row.each_with_index do |value, c|
      return [r, c] if value == target
    end
  end
  nil
end

p find(grid, 9)

# TRY IT: search for 10, which is not in the grid.
