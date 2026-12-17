# Worked answers for quiz 2: Variables
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Make a variable called `language` holding "Ruby", then produce the text
# "I am learning Ruby" using it. (Lesson 009)
def learning
  language = "Ruby"
  "I am learning #{language}"
end

# 2. Produce the class of the value, such as Integer for 5. (Lesson 010)
def class_of(value)
  value.class
end

# 3. Produce the class name as text, such as "String" for "hi". (Lesson 010)
def class_name(value)
  value.class.to_s
end

# 4. Add 10 to the score using +=, then double it using *=, and produce the
# result. (Lesson 011)
def boost(score)
  score += 10
  score *= 2
  score
end

# 5. Build the text "abc" by starting with "a" and using += twice. (Lesson
# 011)
def abc
  text = "a"
  text += "b"
  text += "c"
  text
end

# 6. Produce the name, or "anonymous" if the name is nil. Use ||=. (Lesson
# 011)
def display_name(name)
  name ||= "anonymous"
  name
end

# 7. Produce a list of the two values in swapped order, swapping them with
# parallel assignment first. (Lesson 012)
def swap(a, b)
  a, b = b, a
  [a, b]
end

# 8. The list holds a name and an age. Unpack it with parallel assignment and
# produce "Ada is 36". (Lesson 012)
def describe(pair)
  name, age = pair
  "#{name} is #{age}"
end

# 9. Produce the list without its first element, using * in parallel
# assignment. (Lesson 012)
def all_but_first(list)
  _first, *rest = list
  rest
end

# 10. Produce the last element of the list using * in parallel assignment.
# (Lesson 012)
def last_of(list)
  *_rest, last = list
  last
end

# 11. Produce true if the value is nil, and false otherwise. (Lesson 013)
def missing?(value)
  value.nil?
end

# 12. Produce "nothing" if the value is nil, or the value's inspect form if
# not. (Lesson 013)
def describe_value(value)
  value.nil? ? "nothing" : value.inspect
end

# A constant for challenge 13. Do not change it.
HOURS_PER_DAY = 24

# 13. Produce the number of hours in the given number of days, using the
# constant HOURS_PER_DAY above. (Lesson 014)
def hours_in(days)
  days * HOURS_PER_DAY
end

# 14. Produce a frozen list of the three numbers given. (Lesson 014)
def frozen_list(a, b, c)
  [a, b, c].freeze
end

# 15. Produce the first of the two elements of the pair, ignoring the second
# with an underscore name. (Lesson 016)
def first_only(pair)
  first, _ = pair
  first
end
