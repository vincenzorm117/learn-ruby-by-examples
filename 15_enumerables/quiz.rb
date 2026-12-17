# Quiz 15: Enumerables (lessons 159-172)
#
# Replace each `todo` with your own code, then run: ./quiz 15
# Check just one challenge, such as number 3: ./quiz 15 3
# Worked answers: quiz_answers.rb, next to this file
#
# Most challenges have a one-line answer, using the methods in this section.

# 1. Produce the numbers doubled. (Lesson 160)
def doubled(numbers)
  todo
end

# 2. Produce the odd numbers. (Lesson 160)
def odds(numbers)
  todo
end

# 3. Produce the words that are not empty. (Lesson 160)
def non_empty(words)
  todo
end

# 4. Produce the lengths of the words longer than 3 letters. (Lesson 160)
def long_word_lengths(words)
  todo
end

# 5. Produce the integers in the list of texts, skipping texts that are not
# integers. (Lesson 161)
def integers_in(texts)
  todo
end

# 6. Produce all the words of all the lines, in one list. (Lesson 161)
def all_words(lines)
  todo
end

# 7. Produce the product of the numbers, and 1 for an empty list. (Lesson
# 162)
def product(numbers)
  todo
end

# 8. Produce the total length of all the words. (Lesson 162)
def total_length(words)
  todo
end

# 9. Produce the longest word, using reduce. (Lesson 162)
def longest(words)
  todo
end

# 10. Produce the lines numbered from 1, like ["1: a", "2: b"]. (Lesson 163)
def numbered(lines)
  todo
end

# 11. Produce a hash from each word's length to the word, using
# each_with_object. When several words have the same length, keep the last.
# (Lesson 163)
def by_length(words)
  todo
end

# 12. Produce a hash from the keys to the values, pairing them by position.
# (Lesson 164)
def pair_up(keys, values)
  todo
end

# 13. Produce the sums of the two lists, element by element. (Lesson 164)
def add_lists(a, b)
  todo
end

# 14. Produce the grid with rows and columns swapped. (Lesson 164)
def flip(grid)
  todo
end

# 15. Produce the lines up to the first blank one, not including it. (Lesson
# 165)
def header_lines(lines)
  todo
end

# 16. Produce the first number greater than the limit, or nil. (Lesson 166)
def first_over(numbers, limit)
  todo
end

# 17. Produce true if every word starts with a capital letter. (Lesson 166)
def all_capitalised?(words)
  todo
end

# 18. Produce how many numbers are negative. (Lesson 166)
def negatives(numbers)
  todo
end

# 19. People look like { name: "Ada", age: 36 }. Produce the names of the
# youngest and oldest, as a pair. (Lesson 167)
def youngest_and_oldest(people)
  todo
end

# 20. Produce the list split into rows of the given size. (Lesson 168)
def rows(list, size)
  todo
end

# 21. Produce true if the numbers are in increasing order, each larger than
# the one before. (Lesson 168)
def increasing?(numbers)
  todo
end

# 22. Produce the runs of equal neighbours, like [[1, 1], [2], [1]] for
# [1, 1, 2, 1]. (Lesson 168)
def runs(list)
  todo
end

# 23. Produce the first two elements by calling next on an Enumerator of the
# list. (Lesson 169)
def first_two(list)
  todo
end

# 24. Produce an endless Enumerator of the triangular numbers: 1, 3, 6, 10,
# and so on, each adding the next whole number. (Lesson 170)
def triangular
  todo
end

# 25. Produce the first n primes, using a lazy endless range. A number is
# prime if it is above 1 and no number from 2 to its square root divides it.
# (Lesson 171)
def primes(n)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "doubled" do
  assert_equal [2, 4, 6], doubled([1, 2, 3])
end

check 2, "odds" do
  assert_equal [1, 3], odds([1, 2, 3, 4])
end

check 3, "non_empty" do
  assert_equal %w[a b], non_empty(["a", "", "b", ""])
end

check 4, "long_word_lengths" do
  assert_equal [5, 4], long_word_lengths(%w[apple fig kiwi])
end

check 5, "integers_in" do
  assert_equal [1, 3], integers_in(%w[1 two 3])
end

check 6, "all_words" do
  assert_equal %w[a b c d], all_words(["a b", "c d"])
end

check 7, "product" do
  assert_equal 24, product([2, 3, 4])
  assert_equal 1, product([])
end

check 8, "total_length" do
  assert_equal 7, total_length(%w[hi there])
end

check 9, "longest" do
  assert_equal "banana", longest(%w[fig banana kiwi])
end

check 10, "numbered" do
  assert_equal ["1: a", "2: b"], numbered(%w[a b])
end

check 11, "by_length" do
  assert_equal({ 3 => "fig", 4 => "pear" }, by_length(%w[fig kiwi pear]))
end

check 12, "pair_up" do
  assert_equal({ a: 1, b: 2 }, pair_up([:a, :b], [1, 2]))
end

check 13, "add_lists" do
  assert_equal [11, 22], add_lists([1, 2], [10, 20])
end

check 14, "flip" do
  assert_equal [[1, 3], [2, 4]], flip([[1, 2], [3, 4]])
end

check 15, "header_lines" do
  assert_equal %w[a b], header_lines(["a", "b", "", "c"])
  assert_equal %w[a], header_lines(["a"])
end

check 16, "first_over" do
  assert_equal 12, first_over([3, 12, 20], 10)
  assert_nil first_over([3], 10)
end

check 17, "all_capitalised?" do
  assert_equal true, all_capitalised?(%w[Ada Tim])
  assert_equal false, all_capitalised?(%w[Ada tim])
end

check 18, "negatives" do
  assert_equal 2, negatives([-1, 0, 3, -7])
end

check 19, "youngest_and_oldest" do
  people = [{ name: "Ada", age: 36 }, { name: "Tim", age: 9 }, { name: "Bo", age: 70 }]
  assert_equal %w[Tim Bo], youngest_and_oldest(people)
end

check 20, "rows" do
  assert_equal [[1, 2], [3, 4], [5]], rows([1, 2, 3, 4, 5], 2)
end

check 21, "increasing?" do
  assert_equal true, increasing?([1, 3, 7])
  assert_equal false, increasing?([1, 3, 3])
  assert_equal true, increasing?([5])
end

check 22, "runs" do
  assert_equal [[1, 1], [2], [1]], runs([1, 1, 2, 1])
end

check 23, "first_two" do
  assert_equal [:a, :b], first_two([:a, :b, :c])
end

check 24, "triangular" do
  assert_equal [1, 3, 6, 10, 15], triangular.first(5)
end

check 25, "primes" do
  assert_equal [2, 3, 5, 7, 11, 13], primes(6)
end
