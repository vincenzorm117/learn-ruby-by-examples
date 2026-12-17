# Worked answers for quiz 4: Methods and control flow
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce double the number. (Lesson 029)
def double(n)
  n * 2
end

# 2. Produce a greeting like "Hi, Ada!". The greeting word defaults to "Hi"
# when the caller leaves it out. (Lesson 030)
def greet(name, word = "Hi")
  "#{word}, #{name}!"
end

# 3. Produce the price with tax added. The rate is a keyword that defaults to
# 0.2. (Lesson 031)
def with_tax(price, rate: 0.2)
  price + price * rate
end

# 4. Produce a label like "Ada (36)". Both are required keywords. (Lesson 031)
def label(name:, age:)
  "#{name} (#{age})"
end

# 5. Produce the absolute value without calling .abs: use an early return for
# negative numbers. (Lesson 032)
def absolute(n)
  return -n if n < 0

  n
end

# 6. Produce a list with the quotient and the remainder of a divided by b.
# (Lesson 032)
def divide(a, b)
  [a / b, a % b]
end

# 7. Produce "negative", "zero" or "positive". (Lesson 034)
def sign(n)
  if n < 0
    "negative"
  elsif n == 0
    "zero"
  else
    "positive"
  end
end

# 8. Produce "Fizz" for multiples of 3, "Buzz" for multiples of 5,
# "FizzBuzz" for multiples of both, and the number as text otherwise. (Lesson
# 034)
def fizzbuzz(n)
  if n % 15 == 0
    "FizzBuzz"
  elsif n % 3 == 0
    "Fizz"
  elsif n % 5 == 0
    "Buzz"
  else
    n.to_s
  end
end

# 9. Produce true for leap years: years divisible by 4, except years
# divisible by 100, unless they are also divisible by 400. (Lesson 034)
def leap_year?(year)
  (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
end

# 10. Produce "too short" if the password has fewer than 8 characters,
# otherwise "ok". Use a guard clause with a modifier. (Lesson 035)
def check_password(password)
  return "too short" if password.length < 8

  "ok"
end

# 11. Produce the nickname, or the name if the nickname is nil. Use ||.
# (Lesson 036)
def display_name(name, nickname)
  nickname || name
end

# 12. Produce "even" or "odd" using the ternary operator. (Lesson 036)
def parity(n)
  n.even? ? "even" : "odd"
end

# 13. Produce the name of the day for 1 to 7 ("Monday" to "Sunday"), and
# "unknown" for anything else. Use case. (Lesson 037)
def day_name(n)
  case n
  when 1 then "Monday"
  when 2 then "Tuesday"
  when 3 then "Wednesday"
  when 4 then "Thursday"
  when 5 then "Friday"
  when 6 then "Saturday"
  when 7 then "Sunday"
  else "unknown"
  end
end

# 14. Produce "child" for ages 0 to 12, "teen" for 13 to 19 and "adult" for
# 20 and above. Use case with ranges. (Lesson 037)
def life_stage(age)
  case age
  when 0..12 then "child"
  when 13..19 then "teen"
  else "adult"
  end
end

# 15. Produce "number", "text", "list" or "other" for the value's class. Use
# case with classes. (Lesson 037)
def kind_of_value(value)
  case value
  when Integer, Float then "number"
  when String then "text"
  when Array then "list"
  else "other"
  end
end

# 16. Produce how many times n can be halved (with integer division) before
# it reaches 1. Use while or until. (Lesson 038)
def halvings(n)
  count = 0
  while n > 1
    n /= 2
    count += 1
  end
  count
end

# 17. Produce the first power of 2 that is at least n. Use loop and break
# with a value. (Lesson 039)
def next_power_of_two(n)
  power = 1
  loop do
    break power if power >= n

    power *= 2
  end
end

# 18. Produce the sum of the numbers from 1 to n, adding them up with upto.
# (Lesson 040)
def sum_to(n)
  total = 0
  1.upto(n) { |i| total += i }
  total
end

# 19. Produce the text "3 2 1 go", counting down from n. Use downto. (Lesson
# 040)
def countdown(n)
  text = ""
  n.downto(1) { |i| text += "#{i} " }
  text + "go"
end

# 20. Produce n factorial: 1 * 2 * ... * n, and 1 for 0. (Lesson 041)
def factorial(n)
  result = 1
  (1..n).each { |i| result *= i }
  result
end

# 21. Produce the sum of the numbers from 1 to n that are not multiples of 3.
# Use next. (Lesson 043)
def sum_skipping_threes(n)
  total = 0
  (1..n).each do |i|
    next if i % 3 == 0

    total += i
  end
  total
end

# 22. Produce the first pair [a, b], with a and b from 1 to 9, where a * b
# equals the target, or nil if there is none. Leave both loops at once.
# (Lesson 044)
def factor_pair(target)
  (1..9).each do |a|
    (1..9).each do |b|
      return [a, b] if a * b == target
    end
  end
  nil
end

# 23. Produce the largest of any number of arguments, or nil if there are
# none. (Lesson 045)
def largest(*numbers)
  numbers.max
end

# 24. Produce the text of the keyword arguments, like "a=1, b=2". (Lesson
# 045)
def settings(**options)
  options.map { |key, value| "#{key}=#{value}" }.join(", ")
end

# 25. Produce n cubed. Then replace the whole method, def line included, with
# a one-line method. (Lesson 046)
def cube(n) = n**3
