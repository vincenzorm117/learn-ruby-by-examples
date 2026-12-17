# Worked answers for quiz 15: Enumerables
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the numbers doubled. (Lesson 160)
def doubled(numbers)
  numbers.map { it * 2 }
end

# 2. Produce the odd numbers. (Lesson 160)
def odds(numbers)
  numbers.select(&:odd?)
end

# 3. Produce the words that are not empty. (Lesson 160)
def non_empty(words)
  words.reject(&:empty?)
end

# 4. Produce the lengths of the words longer than 3 letters. (Lesson 160)
def long_word_lengths(words)
  words.select { it.length > 3 }.map(&:length)
end

# 5. Produce the integers in the list of texts, skipping texts that are not
# integers. (Lesson 161)
def integers_in(texts)
  texts.filter_map { Integer(it, exception: false) }
end

# 6. Produce all the words of all the lines, in one list. (Lesson 161)
def all_words(lines)
  lines.flat_map(&:split)
end

# 7. Produce the product of the numbers, and 1 for an empty list. (Lesson
# 162)
def product(numbers)
  numbers.reduce(1, :*)
end

# 8. Produce the total length of all the words. (Lesson 162)
def total_length(words)
  words.sum(&:length)
end

# 9. Produce the longest word, using reduce. (Lesson 162)
def longest(words)
  words.reduce { |best, word| word.length > best.length ? word : best }
end

# 10. Produce the lines numbered from 1, like ["1: a", "2: b"]. (Lesson 163)
def numbered(lines)
  lines.map.with_index(1) { |line, n| "#{n}: #{line}" }
end

# 11. Produce a hash from each word's length to the word, using
# each_with_object. When several words have the same length, keep the last.
# (Lesson 163)
def by_length(words)
  words.each_with_object({}) { |word, result| result[word.length] = word }
end

# 12. Produce a hash from the keys to the values, pairing them by position.
# (Lesson 164)
def pair_up(keys, values)
  keys.zip(values).to_h
end

# 13. Produce the sums of the two lists, element by element. (Lesson 164)
def add_lists(a, b)
  a.zip(b).map(&:sum)
end

# 14. Produce the grid with rows and columns swapped. (Lesson 164)
def flip(grid)
  grid.transpose
end

# 15. Produce the lines up to the first blank one, not including it. (Lesson
# 165)
def header_lines(lines)
  lines.take_while { !it.empty? }
end

# 16. Produce the first number greater than the limit, or nil. (Lesson 166)
def first_over(numbers, limit)
  numbers.find { it > limit }
end

# 17. Produce true if every word starts with a capital letter. (Lesson 166)
def all_capitalised?(words)
  words.all? { it.match?(/\A[A-Z]/) }
end

# 18. Produce how many numbers are negative. (Lesson 166)
def negatives(numbers)
  numbers.count(&:negative?)
end

# 19. People look like { name: "Ada", age: 36 }. Produce the names of the
# youngest and oldest, as a pair. (Lesson 167)
def youngest_and_oldest(people)
  people.minmax_by { it[:age] }.map { it[:name] }
end

# 20. Produce the list split into rows of the given size. (Lesson 168)
def rows(list, size)
  list.each_slice(size).to_a
end

# 21. Produce true if the numbers are in increasing order, each larger than
# the one before. (Lesson 168)
def increasing?(numbers)
  numbers.each_cons(2).all? { |a, b| b > a }
end

# 22. Produce the runs of equal neighbours, like [[1, 1], [2], [1]] for
# [1, 1, 2, 1]. (Lesson 168)
def runs(list)
  list.chunk_while { |a, b| a == b }.to_a
end

# 23. Produce the first two elements by calling next on an Enumerator of the
# list. (Lesson 169)
def first_two(list)
  enum = list.each
  [enum.next, enum.next]
end

# 24. Produce an endless Enumerator of the triangular numbers: 1, 3, 6, 10,
# and so on, each adding the next whole number. (Lesson 170)
def triangular
  Enumerator.new do |yielder|
    total = 0
    (1..).each { |n| yielder << (total += n) }
  end
end

# 25. Produce the first n primes, using a lazy endless range. A number is
# prime if it is above 1 and no number from 2 to its square root divides it.
# (Lesson 171)
def primes(n)
  (2..).lazy.select { |k| (2..Integer.sqrt(k)).none? { (k % it).zero? } }.first(n)
end
