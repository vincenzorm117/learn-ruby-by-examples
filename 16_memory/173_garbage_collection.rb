# 173: Garbage collection
#
# Ruby frees memory for you. Every so often the garbage collector (GC) finds
# the objects that nothing refers to any more and reuses their memory. You
# never free an object yourself: you just stop referring to it.
#
# Run: ./run 173

def live_strings = ObjectSpace.each_object(String).count

GC.start
before = live_strings

junk = Array.new(100_000) { |i| "string number #{i}" }
puts "while we hold them: #{live_strings - before} more strings"

junk = nil # nothing refers to the strings any more
GC.start
puts "after collecting: #{live_strings - before} more strings"
p junk # nil

stats = GC.stat
puts "collections so far: #{stats[:count]}"
puts "objects allocated since start: #{stats[:total_allocated_objects]}"

# TRY IT: remove `junk = nil`. What does the second count say now?
