# 176: Weak references
#
# A normal reference keeps an object alive. A WeakRef refers to an object
# without keeping it alive, so the GC may still collect it. Use one for
# caches of things that can be rebuilt. The GC decides when to collect, so
# the exact output of this lesson can vary.
#
# Run: ./run 176

require "weakref"

def make_weak = WeakRef.new("x" * 1_000_000) # nothing else holds the string

ref = make_weak
puts "alive at first? #{ref.weakref_alive?}"

10.times { GC.start }
puts "alive after GC? #{ref.weakref_alive?.inspect}"

begin
  puts ref.length
rescue WeakRef::RefError => e
  puts "using it now raises: #{e.class}"
end

# A strong reference keeps the object alive.
strong = "y" * 1000
weak = WeakRef.new(strong)
GC.start
puts "with a strong reference: alive? #{weak.weakref_alive?}"

# TRY IT: print `weak.upcase[0, 5]`. A WeakRef passes calls on to its object.
