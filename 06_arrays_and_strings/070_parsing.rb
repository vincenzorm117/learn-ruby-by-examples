# 070: Turning text into values
#
# Programs read text and need numbers. `to_i` and `to_f` are forgiving, and
# `Integer()` and `Float()` are strict (lesson 024). Combine them with split
# and map to read whole lines of data.
#
# Run: ./run 70

line = "3 14 15 92"
numbers = line.split.map(&:to_i)
p numbers
p numbers.sum

p "12.5kg".to_f   # 12.5
p "1,234".delete(",").to_i # 1234

prices = "4.50;3.25;10"
p prices.split(";").map { |price| Float(price) }

# Integer() with exception: false turns bad input into nil, which compact
# can then remove.
inputs = %w[1 2 three 4]
p inputs.map { |s| Integer(s, exception: false) }.compact # [1, 2, 4]

# And the other way: numbers to text with a fixed format.
p 3.14159.to_s
p format("%.1f", 3.14159)
p 1234567.to_s.reverse.scan(/\d{1,3}/).join(",").reverse # "1,234,567"

# TRY IT: parse "10:30" into hours and minutes, and print the total minutes.
