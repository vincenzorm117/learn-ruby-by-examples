# Worked answers for quiz 9: Collections
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the text reversed, by pushing every character onto a stack and
# then popping them all off. (Lesson 096)
def reverse_with_stack(text)
  stack = []
  text.each_char { |c| stack.push(c) }
  result = +""
  result << stack.pop until stack.empty?
  result
end

# 2. Each step is :push with a value, or [:pop]. Run them on an empty queue
# (first in, first out) and produce the values popped, in order. Steps look
# like [[:push, 1], [:push, 2], [:pop]]. (Lesson 096)
def run_queue(steps)
  queue = []
  popped = []
  steps.each do |step|
    case step
    in [:push, value] then queue.push(value)
    in [:pop] then popped << queue.shift
    end
  end
  popped
end

# 3. Produce the words sorted from shortest to longest. (Lesson 097)
def by_length(words)
  words.sort_by(&:length)
end

# 4. Produce the numbers sorted from largest to smallest. (Lesson 097)
def descending(numbers)
  numbers.sort.reverse
end

# 5. People look like { name: "Ada", age: 36 }. Produce the name of the
# oldest. (Lesson 097)
def oldest(people)
  people.max_by { |person| person[:age] }[:name]
end

# 6. Produce the price of the item from the price list, or 0 if it is not
# listed. (Lesson 098)
def price_of(prices, item)
  prices.fetch(item, 0)
end

# 7. Produce a hash from each word to its length. (Lesson 099)
def lengths(words)
  words.to_h { |word| [word, word.length] }
end

# 8. Produce the total of all the values in the hash. (Lesson 099)
def total(hash)
  hash.values.sum
end

# 9. Produce the keys whose values are above the limit. (Lesson 099)
def keys_above(hash, limit)
  hash.select { |_key, value| value > limit }.keys
end

# 10. Count how many times each character appears in the text, using
# Hash.new(0). (Lesson 100)
def char_counts(text)
  counts = Hash.new(0)
  text.each_char { |c| counts[c] += 1 }
  counts
end

# 11. Group the words by their first letter, as a hash from letter to a list
# of words. Use a Hash with a default block. (Lesson 100)
def by_first_letter(words)
  groups = Hash.new { |hash, key| hash[key] = [] }
  words.each { |word| groups[word[0]] << word }
  groups
end

# 12. Produce the settings with the defaults filled in for missing keys.
# (Lesson 101)
def with_defaults(settings, defaults)
  defaults.merge(settings)
end

# 13. Combine two hashes of stock counts, adding the counts for items in
# both. (Lesson 101)
def combine_stock(a, b)
  a.merge(b) { |_item, x, y| x + y }
end

# 14. Produce the hash without the :password key. (Lesson 101)
def public_fields(user)
  user.except(:password)
end

# 15. Produce the most common word in the list. (Lesson 102)
def most_common(words)
  words.tally.max_by { |_word, count| count }.first
end

# 16. Produce a list of two lists: the passing scores (50 and up) and the
# failing ones. (Lesson 102)
def pass_fail(scores)
  scores.partition { |score| score >= 50 }
end

# 17. Produce the letters that appear in both words, as a sorted list.
# (Lesson 103)
def shared_letters(a, b)
  (a.chars.to_set & b.chars.to_set).sort
end

# 18. Produce the first value that appears twice in the list, or nil. Use a
# Set. (Lesson 103)
def first_repeat(list)
  seen = Set.new
  list.each { |item| return item unless seen.add?(item) }
  nil
end

# 19. Produce a hash counting each [x, y] point in the list. (Lesson 104)
def point_counts(points)
  points.tally
end

# 20. Produce the name of the first author of the first book in data shaped
# like { books: [{ authors: [{ name: "..." }] }] }, or nil if any level is
# missing. (Lesson 105)
def first_author(data)
  data.dig(:books, 0, :authors, 0, :name)
end

# 21. Produce the hash with its keys in sorted order. (Lesson 106)
def sorted_by_key(hash)
  hash.sort.to_h
end

# 22. Insert the value into the sorted list, keeping it sorted, and produce
# the list. (Lesson 106)
def insert_sorted(sorted, value)
  index = sorted.bsearch_index { |x| x >= value } || sorted.size
  sorted.insert(index, value)
end

# 23. Produce the n largest numbers, largest first. (Lesson 107)
def top_n(numbers, n)
  numbers.max(n)
end
