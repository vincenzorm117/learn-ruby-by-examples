# 098: Hashes: looking up by key
#
# A Hash maps keys to values. `{ key: value }` uses symbols as keys, which is
# the usual choice. Any object can be a key, with `"key" => value`. Reading a
# missing key gives nil, or use `fetch` to be strict.
#
# Run: ./run 98

ages = { ada: 36, tim: 9 }
p ages[:ada]           # 36
p ages[:bob]           # nil
p ages.fetch(:tim)     # 9
p ages.fetch(:bob, 0)  # 0

ages[:bob] = 50        # add or replace
p ages
p ages.size
p ages.key?(:bob)      # true
p ages.keys
p ages.values

by_name = { "Ada Lovelace" => 1815, [1, 2] => "a list as a key" }
p by_name["Ada Lovelace"]
p by_name[[1, 2]]

# p ages.fetch(:zed) # ERROR KeyError: key not found: :zed

# The shorthand from lesson 031 works here too: { name: } means { name: name }.
name = "Ada"
p({ name: })

# TRY IT: make a hash of three countries and their capitals, and print one.
