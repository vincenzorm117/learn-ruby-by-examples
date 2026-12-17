# Worked answers for quiz 5: Objects and references
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the class of the class of the value. For 5, that is the class of
# Integer. (Lesson 047)
def class_of_class(value)
  value.class.class
end

# 2. Produce true if the object answers the method named by the symbol.
# (Lesson 047)
def can?(object, method_name)
  object.respond_to?(method_name)
end

# 3. Produce true if a and b are the very same object, not just equal.
# (Lesson 048)
def same_object?(a, b)
  a.equal?(b)
end

# 4. Add the item to the end of the caller's list, changing it. (Lesson 049)
def add!(list, item)
  list << item
end

# 5. Produce a new list with the item at the end, leaving the caller's list
# as it was. (Lesson 049)
def with_item(list, item)
  list + [item]
end

# 6. Add "!" to the end of the caller's string, changing it. (Lesson 050)
def exclaim!(text)
  text << "!"
end

# 7. Produce a new string with "!" at the end, leaving the caller's string as
# it was. (Lesson 050)
def exclaimed(text)
  text + "!"
end

# 8. Produce a copy of the list with the item added to the end, using dup.
# (Lesson 051)
def copy_and_add(list, item)
  copy = list.dup
  copy << item
  copy
end

# 9. Produce a copy of the grid (a list of rows, each a list) that can be
# changed in any way without affecting the original. (Lesson 052)
def deep_copy(grid)
  grid.map { |row| row.dup }
end

# 10. Produce a frozen copy of the text, leaving the original changeable.
# (Lesson 053)
def frozen_copy(text)
  text.dup.freeze
end

# 11. Freeze the list and every string in it, and produce the list. (Lesson
# 053)
def freeze_all(list)
  list.each { |item| item.freeze }
  list.freeze
end

# 12. Produce a version of the text that can be changed: the same object if
# it is not frozen, or a copy if it is. (Lesson 054)
def changeable(text)
  +text
end

# 13. Produce true if the two texts turn into the very same symbol object.
# (Lesson 055)
def same_symbol?(a, b)
  a.to_sym.equal?(b.to_sym)
end

# 14. Sort the caller's list in place, and produce the list. (Lesson 056)
def sort_in_place(list)
  list.sort!
  list
end

# 15. Produce the text with spaces removed from both ends. Never produce nil,
# even when there were no spaces to remove. (Lesson 056)
def trimmed(text)
  text.strip
end

# 16. Produce a list of n separate empty lists, so that adding to one does
# not change the others. (Lesson 057)
def empty_rows(n)
  Array.new(n) { [] }
end
