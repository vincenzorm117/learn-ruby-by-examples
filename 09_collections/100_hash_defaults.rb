# 100: Default values
#
# `Hash.new(0)` gives 0 for missing keys, which makes counting easy. For a
# default that is a new object for each key, such as a list, use a block,
# which runs for each missing key and can store the new value.
#
# Run: ./run 100

counts = Hash.new(0)
"mississippi".each_char { |c| counts[c] += 1 }
p counts # {"m" => 1, "i" => 4, "s" => 4, "p" => 2}

groups = Hash.new { |hash, key| hash[key] = [] }
%w[apple avocado banana blueberry cherry].each do |fruit|
  groups[fruit[0]] << fruit
end
p groups

# The default is only a fallback: it is not stored, and key? knows that.
p counts["z"]       # 0
p counts.key?("z")  # false

# TRY IT: try groups = Hash.new([]) instead. What goes wrong? (Lesson 057)
