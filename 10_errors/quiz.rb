# Quiz 10: Errors (lessons 108-118)
#
# Replace each `todo` with your own code, then run: ./quiz 10
# Check just one challenge, such as number 3: ./quiz 10 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce the first element of the list, or raise an error with the
# message "empty list" if there is none. (Lesson 108)
def first!(list)
  todo
end

# 2. Produce a divided by b, or raise an ArgumentError with the message
# "b must not be zero". (Lesson 108)
def divide(a, b)
  todo
end

# 3. Produce the number in the text using Integer(), or 0 if that raises.
# Use begin and rescue. (Lesson 109)
def number_or_zero(text)
  todo
end

# 4. Run the block and produce the message of the error it raises, or nil if
# it raises nothing. (Lesson 109)
def error_message
  todo
end

# 5. Produce :zero for a ZeroDivisionError, :bad_number for an ArgumentError
# and the result otherwise, when dividing 100 by the number in the text.
# (Lesson 110)
def hundred_over(text)
  todo
end

# 6. Produce the class of the error the block raises. (Lesson 110)
def error_class
  todo
end

# 7. Produce true if the error class is a kind of StandardError. (Lesson 111)
def standard?(error_class)
  todo
end

# 8. Run the block and produce its value, adding "done" to the log list
# whether or not it raised. Let any error carry on up. (Lesson 112)
def logged(log)
  todo
end

# 9. Produce [:ok, value] if the block succeeds and [:error, message] if it
# raises. Use rescue and else. (Lesson 112)
def outcome
  todo
end

# 10. Produce the length of the object, or 0 if it has no length method. Use a rescue inside
# the def, without begin. (Lesson 113)
def safe_length(object)
  todo
end

# 11. Call the block up to `times` times until it stops raising, and produce
# its value. If it raises every time, let the last error go up. (Lesson 114)
def with_retries(times)
  todo
end

class ValidationError < StandardError
  attr_reader :field

  # 12. Store the field name, and make the message "FIELD is invalid", like
  # "email is invalid". (Lesson 115)
  def initialize(field)
    todo
  end
end

# 13. Raise a ValidationError for :age if the age is not between 0 and 150.
# Otherwise produce the age. (Lesson 115)
def check_age(age)
  todo
end

class ParseError < StandardError; end

# 14. Produce the number in the text, but turn an ArgumentError into a
# ParseError with the message "not a number: TEXT", so the original becomes
# its cause. (Lesson 116)
def parse(text)
  todo
end

# 15. Find the user by id in a list of hashes like { id: 1 }, raising a
# KeyError if there is none. (Lesson 117)
def find_user!(users, id)
  todo
end

# 16. Parse each text as an Integer. Produce a list of two lists: the numbers
# that parsed, and the texts that did not. (Lesson 118)
def split_parsed(texts)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "first!" do
  assert_equal 1, first!([1, 2])
  assert_raises(RuntimeError, "empty list") { first!([]) }
end

check 2, "divide" do
  assert_equal 5, divide(10, 2)
  assert_raises(ArgumentError, "b must not be zero") { divide(1, 0) }
end

check 3, "number_or_zero" do
  assert_equal 42, number_or_zero("42")
  assert_equal 0, number_or_zero("x")
end

check 4, "error_message" do
  assert_equal "boom", error_message { raise "boom" }
  assert_nil error_message { 1 + 1 }
end

check 5, "hundred_over" do
  assert_equal 25, hundred_over("4")
  assert_equal :zero, hundred_over("0")
  assert_equal :bad_number, hundred_over("four")
end

check 6, "error_class" do
  assert_equal ZeroDivisionError, error_class { 1 / 0 }
  assert_equal KeyError, error_class { {}.fetch(:x) }
end

check 7, "standard?" do
  assert_equal true, standard?(KeyError)
  assert_equal false, standard?(Interrupt)
end

check 8, "logged" do
  log = []
  assert_equal 3, logged(log) { 1 + 2 }
  assert_raises(RuntimeError) { logged(log) { raise "x" } }
  assert_equal ["done", "done"], log
end

check 9, "outcome" do
  assert_equal [:ok, 2], outcome { 1 + 1 }
  assert_equal [:error, "bad"], outcome { raise "bad" }
end

check 10, "safe_length" do
  assert_equal 3, safe_length("abc")
  assert_equal 0, safe_length(42)
end

check 11, "with_retries" do
  calls = 0
  result = with_retries(3) do
    calls += 1
    raise "flaky" if calls < 3

    "worked"
  end
  assert_equal "worked", result
  calls = 0
  assert_raises(RuntimeError) { with_retries(2) { calls += 1; raise "never" } }
  assert_equal 2, calls
end

check 12, "ValidationError" do
  error = ValidationError.new(:email)
  assert_equal :email, error.field
  assert_equal "email is invalid", error.message
end

check 13, "check_age" do
  assert_equal 30, check_age(30)
  error = assert_raises(ValidationError) { check_age(200) }
  assert_equal :age, error.field
end

check 14, "parse" do
  assert_equal 7, parse("7")
  error = assert_raises(ParseError, "not a number: seven") { parse("seven") }
  assert_equal ArgumentError, error.cause.class
end

check 15, "find_user!" do
  users = [{ id: 1, name: "Ada" }]
  assert_equal "Ada", find_user!(users, 1)[:name]
  assert_raises(KeyError) { find_user!(users, 2) }
end

check 16, "split_parsed" do
  assert_equal [[1, 3], ["two", "4x"]], split_parsed(%w[1 two 3 4x])
end
