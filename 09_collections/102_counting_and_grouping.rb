# 102: Counting and grouping
#
# Some jobs come up so often that Ruby has a method for each. `tally` counts
# equal elements, `group_by` sorts elements into groups by a key, `partition`
# splits into two lists, and `each_with_object` builds any result you like.
#
# Run: ./run 102

words = %w[apple bob cat apple dog cat apple]

p words.tally # {"apple" => 3, "bob" => 1, "cat" => 2, "dog" => 1}
p words.tally.max_by { |_word, count| count } # ["apple", 3]

p (1..10).group_by { |n| n % 3 }
p words.uniq.group_by(&:length)

evens, odds = (1..10).partition(&:even?)
p evens, odds

lengths = words.each_with_object({}) do |word, result|
  result[word] = word.length
end
p lengths

p words.count("apple")        # 3
p words.count { |w| w.size > 3 }

# TRY IT: tally the letters of your name.
