# 061: Taking part of an array
#
# `list[start, count]` gives `count` elements from `start`, and `list[range]`
# gives the elements in the range. Both give a new array. `first(n)`,
# `last(n)`, `take` and `drop` say what they mean in words.
#
# Run: ./run 61

numbers = [10, 20, 30, 40, 50]

p numbers[1, 3]    # [20, 30, 40]
p numbers[1..3]    # [20, 30, 40]
p numbers[1...3]   # [20, 30]
p numbers[2..]     # [30, 40, 50]: from 2 to the end
p numbers[..1]     # [10, 20]
p numbers[-2..]    # [40, 50]

p numbers.first(2) # [10, 20]
p numbers.last(2)  # [40, 50]
p numbers.drop(3)  # [40, 50]

# A slice is a copy: changing it leaves the original alone.
part = numbers[0, 2]
part[0] = 99
p numbers[0] # 10

# TRY IT: what does numbers[5, 2] give? And numbers[6, 2]?
