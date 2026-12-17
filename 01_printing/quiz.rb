# Quiz 1: Printing (lessons 001-008)
#
# Replace each `todo` with your own code, then run: ./quiz 1
# Check just one challenge, such as number 3: ./quiz 1 3
# Worked answers: quiz_answers.rb, next to this file
#
# Each challenge is a method, which lessons 029 to 032 explain. For now, just
# put your code where `todo` is. Names in the parentheses after the method's
# name are values you can use.
#
# Some challenges print. The others ask you to "produce" text: for those,
# write the text as the last line, without puts or p, and the method hands it
# back to the check. For example: "I have #{count} cats"

# 1. Print the line: Hello, world! (Lesson 001)
def hello
  todo
end

# 2. Print two lines, "Ruby" and then "is fun", with a single puts. (Lesson
# 004)
def two_lines
  todo
end

# 3. Print "Loading" followed by three dots, with no newline at the end.
# (Lesson 004)
def loading
  todo
end

# 4. Print the text so that its quotes show, like "hi" with the quotes.
# (Lesson 004)
def show_quoted(text)
  todo
end

# 5. Produce the text "I have 3 cats", with the number that is passed in.
# (Lesson 003)
def cats(count)
  todo
end

# 6. Produce text like "Ada likes tea". (Lesson 003)
def likes(name, drink)
  todo
end

# 7. Produce a sum with its answer, like "2 + 3 = 5". Let Ruby do the
# addition. (Lesson 003)
def sum_text(a, b)
  todo
end

# 8. Produce the word three times, separated by spaces, like "go go go".
# (Lesson 003)
def three_times(word)
  todo
end

# 9. Produce the name in capital letters inside a greeting, like
# "HELLO, ADA". Hint: "ada".upcase (Lesson 003)
def shout(name)
  todo
end

# 10. Produce the text #{name} exactly as written, without interpolating it.
# (Lesson 003)
def not_interpolated
  todo
end

# 11. Produce the inspect form of the value, like "[1, 2]" for a list, or
# "\"hi\"" (with the quotes) for the text hi. (Lesson 005)
def programmer_view(value)
  todo
end

# 12. Print the value in the inspect form. (Lesson 005)
def debug_print(value)
  todo
end

# 13. Produce the word right-aligned in 8 columns. (Lesson 006)
def right(word)
  todo
end

# 14. Produce the word left-aligned in 6 columns, followed directly by a |
# character. (Lesson 006)
def left(word)
  todo
end

# 15. Produce the word centred in 9 columns, filling the space with -
# characters. (Lesson 006)
def centred(word)
  todo
end

# 16. Produce the number padded with zeros to 5 digits, like "00042".
# (Lesson 006)
def padded(n)
  todo
end

# 17. Produce the number with exactly two decimals, like "3.14". (Lesson 007)
def two_decimals(x)
  todo
end

# 18. Produce only the first three characters of the word, using format.
# (Lesson 007)
def first_three(word)
  todo
end

# 19. Produce one row of a price list: the item left-aligned in 10 columns,
# then the price right-aligned in 8 columns with two decimals. (Lesson 007)
def price_row(item, price)
  todo
end

# 20. Print the message to standard error, not standard output. (Lesson 008)
def complain(message)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "hello" do
  assert_output("Hello, world!\n") { hello }
end

check 2, "two_lines" do
  assert_output("Ruby\nis fun\n") { two_lines }
end

check 3, "loading" do
  assert_output("Loading...") { loading }
end

check 4, "show_quoted" do
  assert_output("\"hi\"\n") { show_quoted("hi") }
end

check 5, "cats" do
  assert_equal "I have 3 cats", cats(3)
  assert_equal "I have 12 cats", cats(12)
end

check 6, "likes" do
  assert_equal "Ada likes tea", likes("Ada", "tea")
  assert_equal "Bob likes milk", likes("Bob", "milk")
end

check 7, "sum_text" do
  assert_equal "2 + 3 = 5", sum_text(2, 3)
  assert_equal "10 + -4 = 6", sum_text(10, -4)
end

check 8, "three_times" do
  assert_equal "go go go", three_times("go")
  assert_equal "la la la", three_times("la")
end

check 9, "shout" do
  assert_equal "HELLO, ADA", shout("ada")
  assert_equal "HELLO, BOB", shout("Bob")
end

check 10, "not_interpolated" do
  assert_equal "\#{name}", not_interpolated
end

check 11, "programmer_view" do
  assert_equal "[1, 2]", programmer_view([1, 2])
  assert_equal "\"hi\"", programmer_view("hi")
  assert_equal "nil", programmer_view(nil)
end

check 12, "debug_print" do
  assert_output("[1, \"two\"]\n") { debug_print([1, "two"]) }
  assert_output("nil\n") { debug_print(nil) }
end

check 13, "right" do
  assert_equal "     cat", right("cat")
  assert_equal " giraffe", right("giraffe")
end

check 14, "left" do
  assert_equal "cat   |", left("cat")
end

check 15, "centred" do
  assert_equal "---mid---", centred("mid")
  assert_equal "----x----", centred("x")
end

check 16, "padded" do
  assert_equal "00042", padded(42)
  assert_equal "12345", padded(12345)
end

check 17, "two_decimals" do
  assert_equal "3.14", two_decimals(3.14159)
  assert_equal "2.00", two_decimals(2.0)
end

check 18, "first_three" do
  assert_equal "ban", first_three("banana")
  assert_equal "hi", first_three("hi")
end

check 19, "price_row" do
  assert_equal "tea           2.50", price_row("tea", 2.5)
  assert_equal "teapot      120.00", price_row("teapot", 119.999)
end

check 20, "complain" do
  captured = StringIO.new
  original = $stderr
  $stderr = captured
  begin
    assert_output("") { complain("oh no") }
  ensure
    $stderr = original
  end
  assert_equal "oh no\n", captured.string
end
