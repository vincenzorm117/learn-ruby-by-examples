# 032: Return values
#
# A method hands back the value of the last expression it runs, without any
# `return`. Use `return` only to leave early. To hand back several values,
# return a list, and unpack it with parallel assignment.
#
# Run: ./run 32

def square(n)
  n * n
end

def sign(n)
  return "zero" if n == 0 # leave early

  n > 0 ? "positive" : "negative"
end

def min_and_max(numbers)
  [numbers.min, numbers.max] # or: return numbers.min, numbers.max
end

puts square(7)
puts sign(0), sign(-3)

low, high = min_and_max([5, 3, 9])
puts "low #{low}, high #{high}"

# puts and other methods that only print return nil.
result = puts("printing")
p result

# TRY IT: add a puts line at the end of square. What does square(7) give now?
