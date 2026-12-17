# 104: What makes a good hash key
#
# A hash finds keys with `hash` and `eql?`. Strings, symbols, numbers, and
# arrays of them all work. A string key is copied and frozen when stored, so
# changing the original later does no harm. Note that 1 and 1.0 are
# different keys, because 1.eql?(1.0) is false.
#
# Run: ./run 104

key = +"name"
table = { key => "Ada" }
key << "!"
p table           # {"name" => "Ada"}: the stored key was a frozen copy
p table.keys.first.frozen? # true

p({ 1 => "int" }[1.0])  # nil
p({ [1, 2] => "pair" }[[1, 2]]) # "pair": arrays compare by contents

# Strings and symbols are different keys.
mixed = { "a" => 1, a: 2 }
p mixed["a"], mixed[:a]

# A mutable array as a key goes wrong if it changes.
list = [1]
table = { list => "found" }
list << 2
p table[[1, 2]] # nil: the hash filed it under the old contents
table.rehash
p table[[1, 2]] # "found"

# TRY IT: what does { 1 => :a, 1.0 => :b }.size give?
