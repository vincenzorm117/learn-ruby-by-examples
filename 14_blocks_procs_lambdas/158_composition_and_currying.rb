# 158: Combining functions
#
# `f >> g` makes a new function that runs f, then passes the result to g.
# `f << g` runs g first. `curry` turns a function of several arguments into
# one you can give arguments to a few at a time.
#
# Run: ./run 158

strip = ->(s) { s.strip }
upcase = ->(s) { s.upcase }
exclaim = ->(s) { "#{s}!" }

shout = strip >> upcase >> exclaim
p shout.call("  hello  ") # "HELLO!"
p (exclaim << upcase).call("hi") # "HI!": upcase first

# Methods compose too.
p (method(:Integer) >> ->(n) { n * 2 }).call("21") # 42

add = ->(a, b, c) { a + b + c }
add_ten = add.curry[10]
p add_ten[1][2]           # 13
p add.curry[1, 2][3]      # 6

discount = ->(rate, price) { (price * (1 - rate)).round(2) }
ten_percent_off = discount.curry[0.1]
p [20, 35.5].map(&ten_percent_off)

# TRY IT: build a pipeline that splits a sentence, counts the words, and
# formats "N words".
