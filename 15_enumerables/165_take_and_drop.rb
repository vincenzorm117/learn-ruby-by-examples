# 165: Taking and dropping from the front
#
# `take(n)` and `first(n)` give the first n elements, and `drop(n)` all but
# those. `take_while` keeps elements until the block is first false, and
# `drop_while` skips until then.
#
# Run: ./run 165

numbers = [2, 4, 6, 7, 8, 10]

p numbers.take(2)                   # [2, 4]
p numbers.drop(4)                   # [8, 10]
p numbers.take_while(&:even?)       # [2, 4, 6]
p numbers.drop_while(&:even?)       # [7, 8, 10]

log = ["# comment", "# another", "data 1", "# not skipped", "data 2"]
p log.drop_while { it.start_with?("#") }

# Endless ranges are fine with first and take_while, which stop early.
p (1..).first(3)
p (1..).take_while { it * it < 50 }

# TRY IT: from 1.., take the numbers while their sum stays below 100.
