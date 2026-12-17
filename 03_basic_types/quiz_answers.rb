# Worked answers for quiz 3: Basic types
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce 2 to the power of n. (Lesson 017)
def power_of_two(n)
  2**n
end

# 2. Produce how many decimal digits the number has. Hint: turn it into text
# first. (Lesson 017)
def digit_count(n)
  n.to_s.length
end

# 3. Produce one million, written with underscores so it is easy to read.
# (Lesson 018)
def one_million
  1_000_000
end

# 4. Produce the number written in binary, as text, like "101" for 5.
# (Lesson 018)
def binary(n)
  n.to_s(2)
end

# 5. Produce the sum of the number's decimal digits, like 6 for 123. (Lesson
# 018)
def digit_sum(n)
  n.digits.sum
end

# 6. Produce how many whole boxes of `size` the items fill. (Lesson 019)
def full_boxes(items, size)
  items / size
end

# 7. Produce how many boxes are needed for all the items, with the last one
# possibly not full. (Lesson 019)
def boxes_needed(items, size)
  items.ceildiv(size)
end

# 8. Produce the day of the week, 0 to 6, that comes `days` after day
# `today`. Days can be negative, for days in the past. (Lesson 019)
def weekday_after(today, days)
  (today + days) % 7
end

# 9. Produce the average of the two integers as a decimal, so the average of
# 1 and 2 is 1.5. (Lesson 019)
def average(a, b)
  (a + b).fdiv(2)
end

# 10. Produce true if the two floats are within 0.000001 of each other.
# (Lesson 020)
def close_enough?(a, b)
  (a - b).abs < 0.000001
end

# 11. Produce the price rounded to two decimals, as a number. (Lesson 020)
def round_price(price)
  price.round(2)
end

# 12. Produce the exact fraction a/b as a Rational. (Lesson 021)
def fraction(a, b)
  Rational(a, b)
end

# 13. Produce true if the value is truthy, and false if it is falsy. (Lesson
# 022)
def truthy?(value)
  !!value
end

# 14. Turn the text into a symbol. (Lesson 023)
def to_symbol(text)
  text.to_sym
end

# 15. Produce the number in the text, or 0 if the text does not start with a
# number. (Lesson 024)
def lenient_number(text)
  text.to_i
end

# 16. Produce the number in the text, or nil if the text is not entirely a
# whole number. (Lesson 024)
def strict_number(text)
  Integer(text, exception: false)
end

# 17. Produce -1, 0 or 1 to say whether a is smaller than, equal to or larger
# than b. (Lesson 025)
def compare(a, b)
  a <=> b
end

# 18. Keep the volume between 0 and 11. (Lesson 025)
def limit_volume(volume)
  volume.clamp(0, 11)
end

# 19. Produce the length of the long side of a right triangle with short
# sides a and b. (Lesson 026)
def hypotenuse(a, b)
  Math.hypot(a, b)
end

# 20. Produce true if n is even. (Lesson 026)
def even_number?(n)
  n.even?
end

# 21. Produce true if bit number `bit` of n is 1, counting from 0 at the
# lowest bit. (Lesson 027)
def bit_set?(n, bit)
  n[bit] == 1
end

# 22. Produce n with bit number `bit` turned on. (Lesson 027)
def set_bit(n, bit)
  n | (1 << bit)
end

# 23. Produce a list of the numbers from 1 to n, including n. (Lesson 028)
def one_to(n)
  (1..n).to_a
end

# 24. Produce true if the age is in the range 13 to 19, including both.
# (Lesson 028)
def teen?(age)
  (13..19).include?(age)
end

# 25. Produce the sum of the whole numbers from a up to, but not including,
# b. (Lesson 028)
def sum_below(a, b)
  (a...b).sum
end
