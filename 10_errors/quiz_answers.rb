# Worked answers for quiz 10: Errors
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the first element of the list, or raise an error with the
# message "empty list" if there is none. (Lesson 108)
def first!(list)
  raise "empty list" if list.empty?

  list.first
end

# 2. Produce a divided by b, or raise an ArgumentError with the message
# "b must not be zero". (Lesson 108)
def divide(a, b)
  raise ArgumentError, "b must not be zero" if b.zero?

  a / b
end

# 3. Produce the number in the text using Integer(), or 0 if that raises.
# Use begin and rescue. (Lesson 109)
def number_or_zero(text)
  begin
    Integer(text)
  rescue ArgumentError
    0
  end
end

# 4. Run the block and produce the message of the error it raises, or nil if
# it raises nothing. (Lesson 109)
def error_message
  yield
  nil
rescue => e
  e.message
end

# 5. Produce :zero for a ZeroDivisionError, :bad_number for an ArgumentError
# and the result otherwise, when dividing 100 by the number in the text.
# (Lesson 110)
def hundred_over(text)
  100 / Integer(text)
rescue ZeroDivisionError
  :zero
rescue ArgumentError
  :bad_number
end

# 6. Produce the class of the error the block raises. (Lesson 110)
def error_class
  yield
rescue => e
  e.class
end

# 7. Produce true if the error class is a kind of StandardError. (Lesson 111)
def standard?(error_class)
  error_class.ancestors.include?(StandardError)
end

# 8. Run the block and produce its value, adding "done" to the log list
# whether or not it raised. Let any error carry on up. (Lesson 112)
def logged(log)
  yield
ensure
  log << "done"
end

# 9. Produce [:ok, value] if the block succeeds and [:error, message] if it
# raises. Use rescue and else. (Lesson 112)
def outcome
  value = yield
rescue => e
  [:error, e.message]
else
  [:ok, value]
end

# 10. Produce the length of the object, or 0 if it has no length method. Use a rescue inside
# the def, without begin. (Lesson 113)
def safe_length(object)
  object.length
rescue NoMethodError
  0
end

# 11. Call the block up to `times` times until it stops raising, and produce
# its value. If it raises every time, let the last error go up. (Lesson 114)
def with_retries(times)
  tries = 0
  begin
    tries += 1
    yield
  rescue
    retry if tries < times
    raise
  end
end

class ValidationError < StandardError
  attr_reader :field

  # 12. Store the field name, and make the message "FIELD is invalid", like
  # "email is invalid". (Lesson 115)
  def initialize(field)
    @field = field
    super("#{field} is invalid")
  end
end

# 13. Raise a ValidationError for :age if the age is not between 0 and 150.
# Otherwise produce the age. (Lesson 115)
def check_age(age)
  raise ValidationError.new(:age) unless age.between?(0, 150)

  age
end

class ParseError < StandardError; end

# 14. Produce the number in the text, but turn an ArgumentError into a
# ParseError with the message "not a number: TEXT", so the original becomes
# its cause. (Lesson 116)
def parse(text)
  Integer(text)
rescue ArgumentError
  raise ParseError, "not a number: #{text}"
end

# 15. Find the user by id in a list of hashes like { id: 1 }, raising a
# KeyError if there is none. (Lesson 117)
def find_user!(users, id)
  users.find { |user| user[:id] == id } || raise(KeyError, "no user #{id}")
end

# 16. Parse each text as an Integer. Produce a list of two lists: the numbers
# that parsed, and the texts that did not. (Lesson 118)
def split_parsed(texts)
  good = []
  bad = []
  texts.each do |text|
    good << Integer(text)
  rescue ArgumentError
    bad << text
  end
  [good, bad]
end
