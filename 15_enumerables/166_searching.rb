# 166: Finding and testing
#
# `find` (also called `detect`) gives the first element that matches, or
# nil. `find_index` gives its position. `any?`, `all?`, `none?` and `one?`
# answer yes-or-no questions about a whole collection. `count` counts.
#
# Run: ./run 166

numbers = [3, 8, 12, 5, 20]

p numbers.find { it > 10 }        # 12
p numbers.find_index { it > 10 }  # 2
p numbers.find { it > 100 }       # nil

p numbers.any? { it > 15 }        # true
p numbers.all?(Integer)           # true: a pattern instead of a block
p numbers.none?(&:zero?)          # true
p numbers.one? { it > 15 }        # true
p numbers.count(&:even?)          # 3
p numbers.include?(5)             # true

p [].all? { false }               # true: nothing breaks the rule
p ["", nil].any?                  # true: "" is truthy

# TRY IT: does any word in %w[cat horse dog] have exactly 5 letters?
