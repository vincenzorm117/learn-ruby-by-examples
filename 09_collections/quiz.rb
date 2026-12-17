# Quiz 9: Collections (lessons 096-107)
#
# Replace each `todo` with your own code, then run: ./quiz 9
# Check just one challenge, such as number 3: ./quiz 9 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce the text reversed, by pushing every character onto a stack and
# then popping them all off. (Lesson 096)
def reverse_with_stack(text)
  todo
end

# 2. Each step is :push with a value, or [:pop]. Run them on an empty queue
# (first in, first out) and produce the values popped, in order. Steps look
# like [[:push, 1], [:push, 2], [:pop]]. (Lesson 096)
def run_queue(steps)
  todo
end

# 3. Produce the words sorted from shortest to longest. (Lesson 097)
def by_length(words)
  todo
end

# 4. Produce the numbers sorted from largest to smallest. (Lesson 097)
def descending(numbers)
  todo
end

# 5. People look like { name: "Ada", age: 36 }. Produce the name of the
# oldest. (Lesson 097)
def oldest(people)
  todo
end

# 6. Produce the price of the item from the price list, or 0 if it is not
# listed. (Lesson 098)
def price_of(prices, item)
  todo
end

# 7. Produce a hash from each word to its length. (Lesson 099)
def lengths(words)
  todo
end

# 8. Produce the total of all the values in the hash. (Lesson 099)
def total(hash)
  todo
end

# 9. Produce the keys whose values are above the limit. (Lesson 099)
def keys_above(hash, limit)
  todo
end

# 10. Count how many times each character appears in the text, using
# Hash.new(0). (Lesson 100)
def char_counts(text)
  todo
end

# 11. Group the words by their first letter, as a hash from letter to a list
# of words. Use a Hash with a default block. (Lesson 100)
def by_first_letter(words)
  todo
end

# 12. Produce the settings with the defaults filled in for missing keys.
# (Lesson 101)
def with_defaults(settings, defaults)
  todo
end

# 13. Combine two hashes of stock counts, adding the counts for items in
# both. (Lesson 101)
def combine_stock(a, b)
  todo
end

# 14. Produce the hash without the :password key. (Lesson 101)
def public_fields(user)
  todo
end

# 15. Produce the most common word in the list. (Lesson 102)
def most_common(words)
  todo
end

# 16. Produce a list of two lists: the passing scores (50 and up) and the
# failing ones. (Lesson 102)
def pass_fail(scores)
  todo
end

# 17. Produce the letters that appear in both words, as a sorted list.
# (Lesson 103)
def shared_letters(a, b)
  todo
end

# 18. Produce the first value that appears twice in the list, or nil. Use a
# Set. (Lesson 103)
def first_repeat(list)
  todo
end

# 19. Produce a hash counting each [x, y] point in the list. (Lesson 104)
def point_counts(points)
  todo
end

# 20. Produce the name of the first author of the first book in data shaped
# like { books: [{ authors: [{ name: "..." }] }] }, or nil if any level is
# missing. (Lesson 105)
def first_author(data)
  todo
end

# 21. Produce the hash with its keys in sorted order. (Lesson 106)
def sorted_by_key(hash)
  todo
end

# 22. Insert the value into the sorted list, keeping it sorted, and produce
# the list. (Lesson 106)
def insert_sorted(sorted, value)
  todo
end

# 23. Produce the n largest numbers, largest first. (Lesson 107)
def top_n(numbers, n)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "reverse_with_stack" do
  assert_equal "olleh", reverse_with_stack("hello")
  assert_equal "", reverse_with_stack("")
end

check 2, "run_queue" do
  assert_equal [1, 2], run_queue([[:push, 1], [:push, 2], [:pop], [:push, 3], [:pop]])
end

check 3, "by_length" do
  assert_equal %w[a bb ccc], by_length(%w[ccc a bb])
end

check 4, "descending" do
  assert_equal [9, 5, 1], descending([5, 1, 9])
end

check 5, "oldest" do
  assert_equal "Ada", oldest([{ name: "Tim", age: 9 }, { name: "Ada", age: 36 }])
end

check 6, "price_of" do
  prices = { "tea" => 2.5 }
  assert_equal 2.5, price_of(prices, "tea")
  assert_equal 0, price_of(prices, "cake")
end

check 7, "lengths" do
  assert_equal({ "hi" => 2, "you" => 3 }, lengths(%w[hi you]))
end

check 8, "total" do
  assert_equal 6, total({ a: 1, b: 2, c: 3 })
  assert_equal 0, total({})
end

check 9, "keys_above" do
  assert_equal [:b, :c], keys_above({ a: 1, b: 5, c: 9 }, 3)
end

check 10, "char_counts" do
  counts = char_counts("hello")
  assert_equal 2, counts["l"]
  assert_equal 1, counts["h"]
  assert_equal 0, counts["z"]
end

check 11, "by_first_letter" do
  groups = by_first_letter(%w[apple avocado banana])
  assert_equal({ "a" => %w[apple avocado], "b" => %w[banana] }, groups)
end

check 12, "with_defaults" do
  assert_equal({ size: 14, theme: "dark" }, with_defaults({ size: 14 }, { size: 10, theme: "dark" }))
end

check 13, "combine_stock" do
  assert_equal({ apples: 5, pears: 1, plums: 2 }, combine_stock({ apples: 2, pears: 1 }, { apples: 3, plums: 2 }))
end

check 14, "public_fields" do
  assert_equal({ name: "ada" }, public_fields({ name: "ada", password: "secret" }))
end

check 15, "most_common" do
  assert_equal "b", most_common(%w[a b c b a b])
end

check 16, "pass_fail" do
  assert_equal [[50, 90], [10, 49]], pass_fail([50, 10, 90, 49])
end

check 17, "shared_letters" do
  assert_equal %w[r u], shared_letters("ruby", "rust")
end

check 18, "first_repeat" do
  assert_equal 2, first_repeat([1, 2, 3, 2, 1])
  assert_nil first_repeat([1, 2, 3])
end

check 19, "point_counts" do
  assert_equal({ [0, 0] => 2, [1, 2] => 1 }, point_counts([[0, 0], [1, 2], [0, 0]]))
end

check 20, "first_author" do
  data = { books: [{ authors: [{ name: "Frank Herbert" }] }] }
  assert_equal "Frank Herbert", first_author(data)
  assert_nil first_author({ books: [{ authors: [] }] })
  assert_nil first_author({})
end

check 21, "sorted_by_key" do
  assert_equal [:a, :b, :c], sorted_by_key({ c: 1, a: 2, b: 3 }).keys
end

check 22, "insert_sorted" do
  assert_equal [1, 3, 5, 7], insert_sorted([1, 3, 7], 5)
  assert_equal [1, 3, 7, 9], insert_sorted([1, 3, 7], 9)
  assert_equal [0, 1, 3, 7], insert_sorted([1, 3, 7], 0)
end

check 23, "top_n" do
  assert_equal [9, 7], top_n([3, 9, 1, 7], 2)
end
