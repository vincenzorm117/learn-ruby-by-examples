# Quiz 4: Methods and control flow (lessons 029-046)
#
# Replace each `todo` with your own code, then run: ./quiz 4
# Check just one challenge, such as number 3: ./quiz 4 3
# Worked answers: quiz_answers.rb, next to this file
#
# Some challenges ask you to write the whole method: replace `todo` with its
# body, and keep the def line as it is.

# 1. Produce double the number. (Lesson 029)
def double(n)
  todo
end

# 2. Produce a greeting like "Hi, Ada!". The greeting word defaults to "Hi"
# when the caller leaves it out. (Lesson 030)
def greet(name, word = "Hi")
  todo
end

# 3. Produce the price with tax added. The rate is a keyword that defaults to
# 0.2. (Lesson 031)
def with_tax(price, rate: 0.2)
  todo
end

# 4. Produce a label like "Ada (36)". Both are required keywords. (Lesson 031)
def label(name:, age:)
  todo
end

# 5. Produce the absolute value without calling .abs: use an early return for
# negative numbers. (Lesson 032)
def absolute(n)
  todo
end

# 6. Produce a list with the quotient and the remainder of a divided by b.
# (Lesson 032)
def divide(a, b)
  todo
end

# 7. Produce "negative", "zero" or "positive". (Lesson 034)
def sign(n)
  todo
end

# 8. Produce "Fizz" for multiples of 3, "Buzz" for multiples of 5,
# "FizzBuzz" for multiples of both, and the number as text otherwise. (Lesson
# 034)
def fizzbuzz(n)
  todo
end

# 9. Produce true for leap years: years divisible by 4, except years
# divisible by 100, unless they are also divisible by 400. (Lesson 034)
def leap_year?(year)
  todo
end

# 10. Produce "too short" if the password has fewer than 8 characters,
# otherwise "ok". Use a guard clause with a modifier. (Lesson 035)
def check_password(password)
  todo
end

# 11. Produce the nickname, or the name if the nickname is nil. Use ||.
# (Lesson 036)
def display_name(name, nickname)
  todo
end

# 12. Produce "even" or "odd" using the ternary operator. (Lesson 036)
def parity(n)
  todo
end

# 13. Produce the name of the day for 1 to 7 ("Monday" to "Sunday"), and
# "unknown" for anything else. Use case. (Lesson 037)
def day_name(n)
  todo
end

# 14. Produce "child" for ages 0 to 12, "teen" for 13 to 19 and "adult" for
# 20 and above. Use case with ranges. (Lesson 037)
def life_stage(age)
  todo
end

# 15. Produce "number", "text", "list" or "other" for the value's class. Use
# case with classes. (Lesson 037)
def kind_of_value(value)
  todo
end

# 16. Produce how many times n can be halved (with integer division) before
# it reaches 1. Use while or until. (Lesson 038)
def halvings(n)
  todo
end

# 17. Produce the first power of 2 that is at least n. Use loop and break
# with a value. (Lesson 039)
def next_power_of_two(n)
  todo
end

# 18. Produce the sum of the numbers from 1 to n, adding them up with upto.
# (Lesson 040)
def sum_to(n)
  todo
end

# 19. Produce the text "3 2 1 go", counting down from n. Use downto. (Lesson
# 040)
def countdown(n)
  todo
end

# 20. Produce n factorial: 1 * 2 * ... * n, and 1 for 0. (Lesson 041)
def factorial(n)
  todo
end

# 21. Produce the sum of the numbers from 1 to n that are not multiples of 3.
# Use next. (Lesson 043)
def sum_skipping_threes(n)
  todo
end

# 22. Produce the first pair [a, b], with a and b from 1 to 9, where a * b
# equals the target, or nil if there is none. Leave both loops at once.
# (Lesson 044)
def factor_pair(target)
  todo
end

# 23. Produce the largest of any number of arguments, or nil if there are
# none. (Lesson 045)
def largest(*numbers)
  todo
end

# 24. Produce the text of the keyword arguments, like "a=1, b=2". (Lesson
# 045)
def settings(**options)
  todo
end

# 25. Produce n cubed. Then replace the whole method, def line included, with
# a one-line method. (Lesson 046)
def cube(n)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "double" do
  assert_equal 14, double(7)
end

check 2, "greet" do
  assert_equal "Hi, Ada!", greet("Ada")
  assert_equal "Hello, Bob!", greet("Bob", "Hello")
end

check 3, "with_tax" do
  assert_in_delta 120.0, with_tax(100)
  assert_in_delta 110.0, with_tax(100, rate: 0.1)
end

check 4, "label" do
  assert_equal "Ada (36)", label(name: "Ada", age: 36)
  assert_equal "Bob (7)", label(age: 7, name: "Bob")
end

check 5, "absolute" do
  assert_equal 5, absolute(-5)
  assert_equal 5, absolute(5)
  assert_equal 0, absolute(0)
end

check 6, "divide" do
  assert_equal [3, 1], divide(7, 2)
  assert_equal [4, 0], divide(8, 2)
end

check 7, "sign" do
  assert_equal "negative", sign(-2)
  assert_equal "zero", sign(0)
  assert_equal "positive", sign(9)
end

check 8, "fizzbuzz" do
  assert_equal "1", fizzbuzz(1)
  assert_equal "Fizz", fizzbuzz(9)
  assert_equal "Buzz", fizzbuzz(10)
  assert_equal "FizzBuzz", fizzbuzz(30)
end

check 9, "leap_year?" do
  assert_equal true, leap_year?(2024)
  assert_equal false, leap_year?(2023)
  assert_equal false, leap_year?(1900)
  assert_equal true, leap_year?(2000)
end

check 10, "check_password" do
  assert_equal "too short", check_password("abc")
  assert_equal "ok", check_password("abcdefgh")
end

check 11, "display_name" do
  assert_equal "Ada", display_name("Ada", nil)
  assert_equal "Ace", display_name("Ada", "Ace")
end

check 12, "parity" do
  assert_equal "even", parity(4)
  assert_equal "odd", parity(7)
end

check 13, "day_name" do
  assert_equal "Monday", day_name(1)
  assert_equal "Sunday", day_name(7)
  assert_equal "unknown", day_name(8)
end

check 14, "life_stage" do
  assert_equal "child", life_stage(0)
  assert_equal "child", life_stage(12)
  assert_equal "teen", life_stage(13)
  assert_equal "adult", life_stage(20)
end

check 15, "kind_of_value" do
  assert_equal "number", kind_of_value(1)
  assert_equal "number", kind_of_value(1.5)
  assert_equal "text", kind_of_value("x")
  assert_equal "list", kind_of_value([1])
  assert_equal "other", kind_of_value(nil)
end

check 16, "halvings" do
  assert_equal 0, halvings(1)
  assert_equal 3, halvings(8)
  assert_equal 3, halvings(10)
end

check 17, "next_power_of_two" do
  assert_equal 1, next_power_of_two(1)
  assert_equal 8, next_power_of_two(5)
  assert_equal 8, next_power_of_two(8)
end

check 18, "sum_to" do
  assert_equal 55, sum_to(10)
  assert_equal 0, sum_to(0)
end

check 19, "countdown" do
  assert_equal "3 2 1 go", countdown(3)
  assert_equal "go", countdown(0)
end

check 20, "factorial" do
  assert_equal 1, factorial(0)
  assert_equal 120, factorial(5)
end

check 21, "sum_skipping_threes" do
  assert_equal 37, sum_skipping_threes(10)
end

check 22, "factor_pair" do
  assert_equal [2, 6], factor_pair(12)
  assert_equal [7, 7], factor_pair(49)
  assert_nil factor_pair(97)
end

check 23, "largest" do
  assert_equal 9, largest(3, 9, 2)
  assert_nil largest
end

check 24, "settings" do
  assert_equal "a=1, b=2", settings(a: 1, b: 2)
  assert_equal "", settings
end

check 25, "cube" do
  assert_equal 27, cube(3)
  assert_equal(-8, cube(-2))
end
