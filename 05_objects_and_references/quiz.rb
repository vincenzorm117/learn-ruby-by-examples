# Quiz 5: Objects and references (lessons 047-057)
#
# Replace each `todo` with your own code, then run: ./quiz 5
# Check just one challenge, such as number 3: ./quiz 5 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce the class of the class of the value. For 5, that is the class of
# Integer. (Lesson 047)
def class_of_class(value)
  todo
end

# 2. Produce true if the object answers the method named by the symbol.
# (Lesson 047)
def can?(object, method_name)
  todo
end

# 3. Produce true if a and b are the very same object, not just equal.
# (Lesson 048)
def same_object?(a, b)
  todo
end

# 4. Add the item to the end of the caller's list, changing it. (Lesson 049)
def add!(list, item)
  todo
end

# 5. Produce a new list with the item at the end, leaving the caller's list
# as it was. (Lesson 049)
def with_item(list, item)
  todo
end

# 6. Add "!" to the end of the caller's string, changing it. (Lesson 050)
def exclaim!(text)
  todo
end

# 7. Produce a new string with "!" at the end, leaving the caller's string as
# it was. (Lesson 050)
def exclaimed(text)
  todo
end

# 8. Produce a copy of the list with the item added to the end, using dup.
# (Lesson 051)
def copy_and_add(list, item)
  todo
end

# 9. Produce a copy of the grid (a list of rows, each a list) that can be
# changed in any way without affecting the original. (Lesson 052)
def deep_copy(grid)
  todo
end

# 10. Produce a frozen copy of the text, leaving the original changeable.
# (Lesson 053)
def frozen_copy(text)
  todo
end

# 11. Freeze the list and every string in it, and produce the list. (Lesson
# 053)
def freeze_all(list)
  todo
end

# 12. Produce a version of the text that can be changed: the same object if
# it is not frozen, or a copy if it is. (Lesson 054)
def changeable(text)
  todo
end

# 13. Produce true if the two texts turn into the very same symbol object.
# (Lesson 055)
def same_symbol?(a, b)
  todo
end

# 14. Sort the caller's list in place, and produce the list. (Lesson 056)
def sort_in_place(list)
  todo
end

# 15. Produce the text with spaces removed from both ends. Never produce nil,
# even when there were no spaces to remove. (Lesson 056)
def trimmed(text)
  todo
end

# 16. Produce a list of n separate empty lists, so that adding to one does
# not change the others. (Lesson 057)
def empty_rows(n)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "class_of_class" do
  assert_equal Class, class_of_class(5)
  assert_equal Class, class_of_class("x")
end

check 2, "can?" do
  assert_equal true, can?("x", :upcase)
  assert_equal false, can?(5, :upcase)
end

check 3, "same_object?" do
  text = "x"
  assert_equal true, same_object?(text, text)
  assert_equal false, same_object?(text, text.dup)
end

check 4, "add!" do
  list = [1, 2]
  add!(list, 3)
  assert_equal [1, 2, 3], list
end

check 5, "with_item" do
  list = [1, 2]
  assert_equal [1, 2, 3], with_item(list, 3)
  assert_equal [1, 2], list
end

check 6, "exclaim!" do
  text = +"hi"
  exclaim!(text)
  assert_equal "hi!", text
end

check 7, "exclaimed" do
  text = +"hi"
  assert_equal "hi!", exclaimed(text)
  assert_equal "hi", text
end

check 8, "copy_and_add" do
  list = [1]
  copy = copy_and_add(list, 2)
  assert_equal [1, 2], copy
  assert_equal [1], list
end

check 9, "deep_copy" do
  grid = [[1, 2], [3, 4]]
  copy = deep_copy(grid)
  copy[0][0] = 99
  copy[1] << 5
  assert_equal [[1, 2], [3, 4]], grid
  assert_equal [[99, 2], [3, 4, 5]], copy
end

check 10, "frozen_copy" do
  text = +"hi"
  copy = frozen_copy(text)
  assert_equal "hi", copy
  assert copy.frozen?, "the copy should be frozen"
  refute text.frozen?, "the original should not be frozen"
end

check 11, "freeze_all" do
  list = freeze_all([+"a", +"b"])
  assert list.frozen?, "the list should be frozen"
  assert list.all? { |item| item.frozen? }, "every string should be frozen"
end

check 12, "changeable" do
  frozen = "x".freeze
  result = changeable(frozen)
  assert_equal "x", result
  refute result.frozen?, "the result should not be frozen"
  open = +"y"
  assert changeable(open).equal?(open), "an unfrozen string should come back as it is"
end

check 13, "same_symbol?" do
  assert_equal true, same_symbol?("name", "name")
  assert_equal false, same_symbol?("name", "Name")
end

check 14, "sort_in_place" do
  list = [3, 1, 2]
  result = sort_in_place(list)
  assert_equal [1, 2, 3], list
  assert result.equal?(list), "produce the same list, not a copy"
end

check 15, "trimmed" do
  assert_equal "hi", trimmed("  hi  ")
  assert_equal "hi", trimmed("hi")
end

check 16, "empty_rows" do
  rows = empty_rows(3)
  rows[0] << 1
  assert_equal [[1], [], []], rows
end
