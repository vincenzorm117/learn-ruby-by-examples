# Quiz 6: Arrays and strings (lessons 058-072)
#
# Replace each `todo` with your own code, then run: ./quiz 6
# Check just one challenge, such as number 3: ./quiz 6 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce the middle element of a list with an odd number of elements.
# (Lesson 058)
def middle(list)
  todo
end

# 2. Produce the list of words in the text "red green blue", written with %w.
# (Lesson 058)
def colours
  todo
end

# 3. Produce the second-to-last element, or nil if there is none. (Lesson
# 059)
def second_to_last(list)
  todo
end

# 4. Produce the element at the index, or "none" if it is out of range.
# (Lesson 059)
def at_or_none(list, index)
  todo
end

# 5. Produce a list with each number squared. (Lesson 060)
def squares(numbers)
  todo
end

# 6. Produce the lines "1. apple", "2. pear" and so on as a list. (Lesson
# 060)
def numbered(items)
  todo
end

# 7. Produce only the numbers greater than 10. (Lesson 060)
def big_ones(numbers)
  todo
end

# 8. Produce the list without its first and last elements. (Lesson 061)
def inner(list)
  todo
end

# 9. Produce the first n elements. (Lesson 061)
def top(list, n)
  todo
end

# 10. Move the first element of the caller's list to the end, changing the
# list, and produce the list. (Lesson 062)
def rotate_once!(list)
  todo
end

# 11. Remove every nil from the list. (Lesson 062)
def without_nils(list)
  todo
end

# 12. Produce the elements that are in both lists, each once. (Lesson 063)
def common(a, b)
  todo
end

# 13. Produce the list with duplicates removed and the rest sorted. (Lesson
# 063)
def unique_sorted(list)
  todo
end

# 14. Produce the text with only its first letter in capitals. (Lesson 064)
def title(word)
  todo
end

# 15. Produce the text with the spaces at both ends removed, in capitals.
# (Lesson 064)
def tidy_shout(text)
  todo
end

# 16. Produce the words joined with commas and spaces, like "a, b, c".
# (Lesson 065)
def comma_list(words)
  todo
end

# 17. Produce true if the word reads the same backwards. Ignore case.
# (Lesson 066)
def palindrome?(word)
  todo
end

# 18. Produce the initials of the words, like "AL" for "Ada Lovelace".
# (Lesson 066)
def initials(name)
  todo
end

# 19. Produce how many bytes the text takes in UTF-8. (Lesson 067)
def byte_count(text)
  todo
end

# 20. Produce the text with every "cat" replaced by "dog". (Lesson 068)
def dogify(text)
  todo
end

# 21. Produce how many vowels (a, e, i, o, u) the text has, upper or lower
# case. (Lesson 068)
def vowel_count(text)
  todo
end

# 22. Produce the words of the text, without punctuation or extra spaces.
# Hint: scan for runs of letters. (Lesson 068)
def words(text)
  todo
end

# 23. Produce the sum of the numbers in a text like "1,2,3". (Lesson 070)
def sum_csv(text)
  todo
end

# 24. Produce the minutes since midnight for a time like "10:30". (Lesson
# 070)
def minutes(time)
  todo
end

# 25. Produce the three-line text "Name: Ada\nAge: 36\n" with a heredoc.
# (Lesson 071)
def card(name, age)
  todo
end

# 26. Produce true if the text is a valid code: two capital letters, a dash
# and three digits, like "AB-123", and nothing else. (Lesson 072)
def valid_code?(text)
  todo
end

# 27. Produce the year, month and day of a date like "2026-12-17" as a list
# of integers. Use a regular expression with groups. (Lesson 072)
def date_parts(text)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "middle" do
  assert_equal 2, middle([1, 2, 3])
  assert_equal "c", middle(%w[a b c d e])
end

check 2, "colours" do
  assert_equal ["red", "green", "blue"], colours
end

check 3, "second_to_last" do
  assert_equal 2, second_to_last([1, 2, 3])
  assert_nil second_to_last([1])
end

check 4, "at_or_none" do
  assert_equal "b", at_or_none(%w[a b], 1)
  assert_equal "none", at_or_none(%w[a b], 5)
end

check 5, "squares" do
  assert_equal [1, 4, 9], squares([1, 2, 3])
  assert_equal [], squares([])
end

check 6, "numbered" do
  assert_equal ["1. apple", "2. pear"], numbered(%w[apple pear])
end

check 7, "big_ones" do
  assert_equal [11, 50], big_ones([1, 11, 10, 50])
end

check 8, "inner" do
  assert_equal [2, 3], inner([1, 2, 3, 4])
  assert_equal [], inner([1, 2])
end

check 9, "top" do
  assert_equal [5, 4], top([5, 4, 3], 2)
  assert_equal [5], top([5], 3)
end

check 10, "rotate_once!" do
  list = [1, 2, 3]
  rotate_once!(list)
  assert_equal [2, 3, 1], list
end

check 11, "without_nils" do
  assert_equal [1, 2], without_nils([nil, 1, nil, 2])
end

check 12, "common" do
  assert_equal [2, 3], common([1, 2, 2, 3], [3, 2, 4])
end

check 13, "unique_sorted" do
  assert_equal [1, 2, 3], unique_sorted([3, 1, 3, 2, 1])
end

check 14, "title" do
  assert_equal "Ruby", title("rUBY")
end

check 15, "tidy_shout" do
  assert_equal "HELLO", tidy_shout("  hello \n")
end

check 16, "comma_list" do
  assert_equal "a, b, c", comma_list(%w[a b c])
  assert_equal "a", comma_list(["a"])
end

check 17, "palindrome?" do
  assert_equal true, palindrome?("Racecar")
  assert_equal false, palindrome?("Ruby")
end

check 18, "initials" do
  assert_equal "AL", initials("Ada Lovelace")
  assert_equal "GMH", initials("Grace Murray Hopper")
end

check 19, "byte_count" do
  assert_equal 3, byte_count("abc")
  assert_equal 5, byte_count("\u00e9t\u00e9") # été
end

check 20, "dogify" do
  assert_equal "a dog and a dog", dogify("a cat and a cat")
end

check 21, "vowel_count" do
  assert_equal 5, vowel_count("Education")
  assert_equal 0, vowel_count("rhythm")
end

check 22, "words" do
  assert_equal ["Hello", "world", "how", "are", "you"], words("Hello, world! how are   you?")
end

check 23, "sum_csv" do
  assert_equal 6, sum_csv("1,2,3")
  assert_equal 10, sum_csv("10")
end

check 24, "minutes" do
  assert_equal 630, minutes("10:30")
  assert_equal 5, minutes("00:05")
end

check 25, "card" do
  assert_equal "Name: Ada\nAge: 36\n", card("Ada", 36)
end

check 26, "valid_code?" do
  assert_equal true, valid_code?("AB-123")
  assert_equal false, valid_code?("ab-123")
  assert_equal false, valid_code?("AB-1234")
  assert_equal false, valid_code?("xAB-123")
end

check 27, "date_parts" do
  assert_equal [2026, 12, 17], date_parts("2026-12-17")
end
