# 124: require: using the standard library
#
# Ruby ships with a standard library of extra modules. Unlike the core
# classes, they are loaded only when you `require` them by name. Ruby finds
# them by searching the folders in $LOAD_PATH. Gems you install later are
# loaded the same way.
#
# Run: ./run 124

require "json"
require "time"
require "securerandom"

data = { name: "Ada", langs: ["Ruby", "Rust"] }
text = JSON.generate(data)
puts text
p JSON.parse(text, symbolize_names: true)

p Time.iso8601("2026-12-17T10:00:00Z").year
p SecureRandom.hex(4).length # 8 random hexadecimal digits

p $LOAD_PATH.size # where require looks

# Core classes, such as String, Set and Integer, need no require at all.
p Set[1, 2]

# require "jsonn" # ERROR LoadError: cannot load such file -- jsonn

# TRY IT: require "prime" and print Prime.first(10). Is it in the standard
# library, or a bundled gem?
