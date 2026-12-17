# Worked answers for quiz 1: Printing
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print the line: Hello, world! (Lesson 001)
def hello
  puts "Hello, world!"
end

# 2. Print two lines, "Ruby" and then "is fun", with a single puts. (Lesson
# 004)
def two_lines
  puts "Ruby", "is fun"
end

# 3. Print "Loading" followed by three dots, with no newline at the end.
# (Lesson 004)
def loading
  print "Loading..."
end

# 4. Print the text so that its quotes show, like "hi" with the quotes.
# (Lesson 004)
def show_quoted(text)
  p text
end

# 5. Produce the text "I have 3 cats", with the number that is passed in.
# (Lesson 003)
def cats(count)
  "I have #{count} cats"
end

# 6. Produce text like "Ada likes tea". (Lesson 003)
def likes(name, drink)
  "#{name} likes #{drink}"
end

# 7. Produce a sum with its answer, like "2 + 3 = 5". Let Ruby do the
# addition. (Lesson 003)
def sum_text(a, b)
  "#{a} + #{b} = #{a + b}"
end

# 8. Produce the word three times, separated by spaces, like "go go go".
# (Lesson 003)
def three_times(word)
  "#{word} #{word} #{word}"
end

# 9. Produce the name in capital letters inside a greeting, like
# "HELLO, ADA". Hint: "ada".upcase (Lesson 003)
def shout(name)
  "HELLO, #{name.upcase}"
end

# 10. Produce the text #{name} exactly as written, without interpolating it.
# (Lesson 003)
def not_interpolated
  '#{name}'
end

# 11. Produce the inspect form of the value, like "[1, 2]" for a list, or
# "\"hi\"" (with the quotes) for the text hi. (Lesson 005)
def programmer_view(value)
  value.inspect
end

# 12. Print the value in the inspect form. (Lesson 005)
def debug_print(value)
  p value
end

# 13. Produce the word right-aligned in 8 columns. (Lesson 006)
def right(word)
  format("%8s", word)
end

# 14. Produce the word left-aligned in 6 columns, followed directly by a |
# character. (Lesson 006)
def left(word)
  format("%-6s|", word)
end

# 15. Produce the word centred in 9 columns, filling the space with -
# characters. (Lesson 006)
def centred(word)
  word.center(9, "-")
end

# 16. Produce the number padded with zeros to 5 digits, like "00042".
# (Lesson 006)
def padded(n)
  format("%05d", n)
end

# 17. Produce the number with exactly two decimals, like "3.14". (Lesson 007)
def two_decimals(x)
  format("%.2f", x)
end

# 18. Produce only the first three characters of the word, using format.
# (Lesson 007)
def first_three(word)
  format("%.3s", word)
end

# 19. Produce one row of a price list: the item left-aligned in 10 columns,
# then the price right-aligned in 8 columns with two decimals. (Lesson 007)
def price_row(item, price)
  format("%-10s%8.2f", item, price)
end

# 20. Print the message to standard error, not standard output. (Lesson 008)
def complain(message)
  warn message
end
