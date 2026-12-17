# Quiz 2: Variables (lessons 009-016)
#
# Replace each `todo` with your own code, then run: ./quiz 2
# Check just one challenge, such as number 3: ./quiz 2 3
# Worked answers: quiz_answers.rb, next to this file
#
# A method hands back the value of its last line. Lesson 032 explains this.

# 1. Make a variable called `language` holding "Ruby", then produce the text
# "I am learning Ruby" using it. (Lesson 009)
def learning
  todo
end

# 2. Produce the class of the value, such as Integer for 5. (Lesson 010)
def class_of(value)
  todo
end

# 3. Produce the class name as text, such as "String" for "hi". (Lesson 010)
def class_name(value)
  todo
end

# 4. Add 10 to the score using +=, then double it using *=, and produce the
# result. (Lesson 011)
def boost(score)
  todo
end

# 5. Build the text "abc" by starting with "a" and using += twice. (Lesson
# 011)
def abc
  todo
end

# 6. Produce the name, or "anonymous" if the name is nil. Use ||=. (Lesson
# 011)
def display_name(name)
  todo
end

# 7. Produce a list of the two values in swapped order, swapping them with
# parallel assignment first. (Lesson 012)
def swap(a, b)
  todo
end

# 8. The list holds a name and an age. Unpack it with parallel assignment and
# produce "Ada is 36". (Lesson 012)
def describe(pair)
  todo
end

# 9. Produce the list without its first element, using * in parallel
# assignment. (Lesson 012)
def all_but_first(list)
  todo
end

# 10. Produce the last element of the list using * in parallel assignment.
# (Lesson 012)
def last_of(list)
  todo
end

# 11. Produce true if the value is nil, and false otherwise. (Lesson 013)
def missing?(value)
  todo
end

# 12. Produce "nothing" if the value is nil, or the value's inspect form if
# not. (Lesson 013)
def describe_value(value)
  todo
end

# A constant for challenge 13. Do not change it.
HOURS_PER_DAY = 24

# 13. Produce the number of hours in the given number of days, using the
# constant HOURS_PER_DAY above. (Lesson 014)
def hours_in(days)
  todo
end

# 14. Produce a frozen list of the three numbers given. (Lesson 014)
def frozen_list(a, b, c)
  todo
end

# 15. Produce the first of the two elements of the pair, ignoring the second
# with an underscore name. (Lesson 016)
def first_only(pair)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "learning" do
  assert_equal "I am learning Ruby", learning
end

check 2, "class_of" do
  assert_equal Integer, class_of(5)
  assert_equal String, class_of("five")
  assert_equal NilClass, class_of(nil)
end

check 3, "class_name" do
  assert_equal "String", class_name("hi")
  assert_equal "Array", class_name([])
end

check 4, "boost" do
  assert_equal 30, boost(5)
  assert_equal 20, boost(0)
end

check 5, "abc" do
  assert_equal "abc", abc
end

check 6, "display_name" do
  assert_equal "Ada", display_name("Ada")
  assert_equal "anonymous", display_name(nil)
end

check 7, "swap" do
  assert_equal [2, 1], swap(1, 2)
  assert_equal ["b", "a"], swap("a", "b")
end

check 8, "describe" do
  assert_equal "Ada is 36", describe(["Ada", 36])
  assert_equal "Bob is 7", describe(["Bob", 7])
end

check 9, "all_but_first" do
  assert_equal [2, 3], all_but_first([1, 2, 3])
  assert_equal [], all_but_first([1])
end

check 10, "last_of" do
  assert_equal 3, last_of([1, 2, 3])
  assert_equal "z", last_of(["z"])
end

check 11, "missing?" do
  assert_equal true, missing?(nil)
  assert_equal false, missing?(0)
  assert_equal false, missing?(false)
end

check 12, "describe_value" do
  assert_equal "nothing", describe_value(nil)
  assert_equal "\"hi\"", describe_value("hi")
  assert_equal "0", describe_value(0)
end

check 13, "hours_in" do
  assert_equal 48, hours_in(2)
  assert_equal 0, hours_in(0)
end

check 14, "frozen_list" do
  list = frozen_list(1, 2, 3)
  assert_equal [1, 2, 3], list
  assert list.frozen?, "the list should be frozen"
end

check 15, "first_only" do
  assert_equal "a", first_only(["a", "b"])
end
