# Worked answers for quiz 6: Arrays and strings
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the middle element of a list with an odd number of elements.
# (Lesson 058)
def middle(list)
  list[list.size / 2]
end

# 2. Produce the list of words in the text "red green blue", written with %w.
# (Lesson 058)
def colours
  %w[red green blue]
end

# 3. Produce the second-to-last element, or nil if there is none. (Lesson
# 059)
def second_to_last(list)
  list[-2]
end

# 4. Produce the element at the index, or "none" if it is out of range.
# (Lesson 059)
def at_or_none(list, index)
  list.fetch(index, "none")
end

# 5. Produce a list with each number squared. (Lesson 060)
def squares(numbers)
  numbers.map { |n| n * n }
end

# 6. Produce the lines "1. apple", "2. pear" and so on as a list. (Lesson
# 060)
def numbered(items)
  items.each_with_index.map { |item, i| "#{i + 1}. #{item}" }
end

# 7. Produce only the numbers greater than 10. (Lesson 060)
def big_ones(numbers)
  numbers.select { |n| n > 10 }
end

# 8. Produce the list without its first and last elements. (Lesson 061)
def inner(list)
  list[1...-1]
end

# 9. Produce the first n elements. (Lesson 061)
def top(list, n)
  list.first(n)
end

# 10. Move the first element of the caller's list to the end, changing the
# list, and produce the list. (Lesson 062)
def rotate_once!(list)
  list.push(list.shift)
end

# 11. Remove every nil from the list. (Lesson 062)
def without_nils(list)
  list.compact
end

# 12. Produce the elements that are in both lists, each once. (Lesson 063)
def common(a, b)
  a & b
end

# 13. Produce the list with duplicates removed and the rest sorted. (Lesson
# 063)
def unique_sorted(list)
  list.uniq.sort
end

# 14. Produce the text with only its first letter in capitals. (Lesson 064)
def title(word)
  word.capitalize
end

# 15. Produce the text with the spaces at both ends removed, in capitals.
# (Lesson 064)
def tidy_shout(text)
  text.strip.upcase
end

# 16. Produce the words joined with commas and spaces, like "a, b, c".
# (Lesson 065)
def comma_list(words)
  words.join(", ")
end

# 17. Produce true if the word reads the same backwards. Ignore case.
# (Lesson 066)
def palindrome?(word)
  word.downcase == word.downcase.reverse
end

# 18. Produce the initials of the words, like "AL" for "Ada Lovelace".
# (Lesson 066)
def initials(name)
  name.split.map { |word| word[0] }.join
end

# 19. Produce how many bytes the text takes in UTF-8. (Lesson 067)
def byte_count(text)
  text.bytesize
end

# 20. Produce the text with every "cat" replaced by "dog". (Lesson 068)
def dogify(text)
  text.gsub("cat", "dog")
end

# 21. Produce how many vowels (a, e, i, o, u) the text has, upper or lower
# case. (Lesson 068)
def vowel_count(text)
  text.downcase.count("aeiou")
end

# 22. Produce the words of the text, without punctuation or extra spaces.
# Hint: scan for runs of letters. (Lesson 068)
def words(text)
  text.scan(/[a-zA-Z]+/)
end

# 23. Produce the sum of the numbers in a text like "1,2,3". (Lesson 070)
def sum_csv(text)
  text.split(",").map(&:to_i).sum
end

# 24. Produce the minutes since midnight for a time like "10:30". (Lesson
# 070)
def minutes(time)
  hours, mins = time.split(":").map(&:to_i)
  hours * 60 + mins
end

# 25. Produce the three-line text "Name: Ada\nAge: 36\n" with a heredoc.
# (Lesson 071)
def card(name, age)
  <<~TEXT
    Name: #{name}
    Age: #{age}
  TEXT
end

# 26. Produce true if the text is a valid code: two capital letters, a dash
# and three digits, like "AB-123", and nothing else. (Lesson 072)
def valid_code?(text)
  text.match?(/\A[A-Z]{2}-\d{3}\z/)
end

# 27. Produce the year, month and day of a date like "2026-12-17" as a list
# of integers. Use a regular expression with groups. (Lesson 072)
def date_parts(text)
  m = text.match(/(\d+)-(\d+)-(\d+)/)
  [m[1].to_i, m[2].to_i, m[3].to_i]
end
