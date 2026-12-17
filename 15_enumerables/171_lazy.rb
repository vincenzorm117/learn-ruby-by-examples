# 171: Lazy enumerators
#
# Normally map and select build a whole list before the next step starts,
# which never finishes on an endless sequence. After `.lazy`, each element
# goes through every step before the next one starts, and nothing runs until
# you ask for results with first, take or to_a.
#
# Run: ./run 171

squares_of_odd = (1..).lazy.select(&:odd?).map { it * it }
p squares_of_odd.first(5) # [1, 9, 25, 49, 81]

# Watch the order of work: each number goes all the way through first.
(1..3).lazy.map { puts "map #{it}"; it * 10 }.select { puts "select #{it}"; true }.to_a

# Lazy also saves work on big finite lists when you only need a few results.
p (1..1_000_000).lazy.map { it * 3 }.select { (it % 7).zero? }.first(3)

# (1..).map { it * 2 }.first(3) # never ends: map tries to finish first

# TRY IT: find the first 3 numbers above 1000 whose digits add up to 10.
