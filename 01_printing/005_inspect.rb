# 005: Seeing inside values with inspect
#
# Every value has two text forms. `to_s` is for people, and is what `puts`
# and interpolation use. `inspect` is for programmers, and is what `p` uses.
# For lists and tables, the difference matters a lot.
#
# Run: ./run 5

list = [1, "two", :three, nil]

puts list          # one element per line, and nil shows as an empty line
p list             # [1, "two", :three, nil]
puts list.inspect  # the same text as p

table = { name: "Ada", year: 1815 }
puts "table is #{table}"         # a hash's to_s is the same as its inspect
puts "name is #{table[:name].inspect}"

# pp ("pretty print") spreads a big value over several lines when it does not
# fit in one.
pp({ languages: ["Ruby", "Rust", "Elixir", "Haskell", "Python", "Smalltalk"],
     years: [1995, 2015, 2012, 1990, 1991, 1972] })

# TRY IT: print the list with `print list` and compare.
