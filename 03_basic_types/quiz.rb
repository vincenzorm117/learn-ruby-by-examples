# Quiz 3: Basic types (lessons 017-028)
#
# Replace each `todo` with your own code, then run: ./quiz 3
# Check just one challenge, such as number 3: ./quiz 3 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce 2 to the power of n. (Lesson 017)
def power_of_two(n)
  todo
end

# 2. Produce how many decimal digits the number has. Hint: turn it into text
# first. (Lesson 017)
def digit_count(n)
  todo
end

# 3. Produce one million, written with underscores so it is easy to read.
# (Lesson 018)
def one_million
  todo
end

# 4. Produce the number written in binary, as text, like "101" for 5.
# (Lesson 018)
def binary(n)
  todo
end

# 5. Produce the sum of the number's decimal digits, like 6 for 123. (Lesson
# 018)
def digit_sum(n)
  todo
end

# 6. Produce how many whole boxes of `size` the items fill. (Lesson 019)
def full_boxes(items, size)
  todo
end

# 7. Produce how many boxes are needed for all the items, with the last one
# possibly not full. (Lesson 019)
def boxes_needed(items, size)
  todo
end

# 8. Produce the day of the week, 0 to 6, that comes `days` after day
# `today`. Days can be negative, for days in the past. (Lesson 019)
def weekday_after(today, days)
  todo
end

# 9. Produce the average of the two integers as a decimal, so the average of
# 1 and 2 is 1.5. (Lesson 019)
def average(a, b)
  todo
end

# 10. Produce true if the two floats are within 0.000001 of each other.
# (Lesson 020)
def close_enough?(a, b)
  todo
end

# 11. Produce the price rounded to two decimals, as a number. (Lesson 020)
def round_price(price)
  todo
end

# 12. Produce the exact fraction a/b as a Rational. (Lesson 021)
def fraction(a, b)
  todo
end

# 13. Produce true if the value is truthy, and false if it is falsy. (Lesson
# 022)
def truthy?(value)
  todo
end

# 14. Turn the text into a symbol. (Lesson 023)
def to_symbol(text)
  todo
end

# 15. Produce the number in the text, or 0 if the text does not start with a
# number. (Lesson 024)
def lenient_number(text)
  todo
end

# 16. Produce the number in the text, or nil if the text is not entirely a
# whole number. (Lesson 024)
def strict_number(text)
  todo
end

# 17. Produce -1, 0 or 1 to say whether a is smaller than, equal to or larger
# than b. (Lesson 025)
def compare(a, b)
  todo
end

# 18. Keep the volume between 0 and 11. (Lesson 025)
def limit_volume(volume)
  todo
end

# 19. Produce the length of the long side of a right triangle with short
# sides a and b. (Lesson 026)
def hypotenuse(a, b)
  todo
end

# 20. Produce true if n is even. (Lesson 026)
def even_number?(n)
  todo
end

# 21. Produce true if bit number `bit` of n is 1, counting from 0 at the
# lowest bit. (Lesson 027)
def bit_set?(n, bit)
  todo
end

# 22. Produce n with bit number `bit` turned on. (Lesson 027)
def set_bit(n, bit)
  todo
end

# 23. Produce a list of the numbers from 1 to n, including n. (Lesson 028)
def one_to(n)
  todo
end

# 24. Produce true if the age is in the range 13 to 19, including both.
# (Lesson 028)
def teen?(age)
  todo
end

# 25. Produce the sum of the whole numbers from a up to, but not including,
# b. (Lesson 028)
def sum_below(a, b)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "power_of_two" do
  assert_equal 1024, power_of_two(10)
  assert_equal 1267650600228229401496703205376, power_of_two(100)
end

check 2, "digit_count" do
  assert_equal 3, digit_count(123)
  assert_equal 31, digit_count(2**100)
end

check 3, "one_million" do
  assert_equal 1000000, one_million
end

check 4, "binary" do
  assert_equal "101", binary(5)
  assert_equal "11111111", binary(255)
end

check 5, "digit_sum" do
  assert_equal 6, digit_sum(123)
  assert_equal 0, digit_sum(0)
end

check 6, "full_boxes" do
  assert_equal 3, full_boxes(10, 3)
  assert_equal 2, full_boxes(8, 4)
end

check 7, "boxes_needed" do
  assert_equal 4, boxes_needed(10, 3)
  assert_equal 2, boxes_needed(8, 4)
end

check 8, "weekday_after" do
  assert_equal 2, weekday_after(5, 4)
  assert_equal 6, weekday_after(1, -2)
  assert_equal 3, weekday_after(3, 700)
end

check 9, "average" do
  assert_equal 1.5, average(1, 2)
  assert_equal 4.0, average(3, 5)
end

check 10, "close_enough?" do
  assert_equal true, close_enough?(0.1 + 0.2, 0.3)
  assert_equal false, close_enough?(0.1, 0.2)
end

check 11, "round_price" do
  assert_equal 3.14, round_price(3.14159)
  assert_equal 2.0, round_price(1.999)
end

check 12, "fraction" do
  assert_equal Rational(1, 3), fraction(1, 3)
  assert_equal Rational(1, 2), fraction(2, 4)
end

check 13, "truthy?" do
  assert_equal true, truthy?(0)
  assert_equal true, truthy?("")
  assert_equal false, truthy?(nil)
  assert_equal false, truthy?(false)
end

check 14, "to_symbol" do
  assert_equal :ruby, to_symbol("ruby")
end

check 15, "lenient_number" do
  assert_equal 42, lenient_number("42 apples")
  assert_equal 0, lenient_number("apples")
end

check 16, "strict_number" do
  assert_equal 42, strict_number("42")
  assert_nil strict_number("42 apples")
  assert_nil strict_number("apples")
end

check 17, "compare" do
  assert_equal(-1, compare(1, 2))
  assert_equal 0, compare(2, 2)
  assert_equal 1, compare("b", "a")
end

check 18, "limit_volume" do
  assert_equal 11, limit_volume(20)
  assert_equal 0, limit_volume(-3)
  assert_equal 5, limit_volume(5)
end

check 19, "hypotenuse" do
  assert_in_delta 5.0, hypotenuse(3, 4)
  assert_in_delta 13.0, hypotenuse(5, 12)
end

check 20, "even_number?" do
  assert_equal true, even_number?(4)
  assert_equal false, even_number?(7)
end

check 21, "bit_set?" do
  assert_equal true, bit_set?(0b100, 2)
  assert_equal false, bit_set?(0b100, 1)
end

check 22, "set_bit" do
  assert_equal 0b101, set_bit(0b001, 2)
  assert_equal 0b101, set_bit(0b101, 0)
end

check 23, "one_to" do
  assert_equal [1, 2, 3], one_to(3)
  assert_equal [], one_to(0)
end

check 24, "teen?" do
  assert_equal true, teen?(13)
  assert_equal true, teen?(19)
  assert_equal false, teen?(20)
end

check 25, "sum_below" do
  assert_equal 10, sum_below(1, 5)
  assert_equal 0, sum_below(3, 3)
end
