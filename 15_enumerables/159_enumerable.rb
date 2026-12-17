# 159: Enumerable: one set of methods for every collection
#
# Arrays, hashes, ranges, sets and many other classes all include the
# Enumerable module (lesson 131), so the same methods work on all of them.
# Learn them once and use them everywhere. This section goes through the
# most useful ones.
#
# Run: ./run 159

collections = [[3, 1, 2], (1..3), Set[3, 1, 2], { a: 1, b: 2 }]

collections.each do |collection|
  puts "#{collection.class}: count #{collection.count}, " \
       "first #{collection.first.inspect}, sorted #{collection.sort.inspect}"
end

p Array.include?(Enumerable), Hash.include?(Enumerable), Range.include?(Enumerable)
p Enumerable.instance_methods.size
p Enumerable.instance_methods.sort.first(12)

# TRY IT: does String include Enumerable? What about "abc".each_char?
