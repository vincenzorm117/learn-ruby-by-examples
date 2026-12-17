# 156: Closures
#
# A block, proc or lambda remembers the variables around where it was
# written, and sees their current values when it runs, not the values from
# when it was made. That is what makes it a closure (lesson 147).
#
# Run: ./run 156

multiplier = 2
times = ->(x) { x * multiplier }
p times.call(5) # 10
multiplier = 10
p times.call(5) # 50: it sees the variable, not a copy of the old value

def make_multiplier(factor)
  ->(x) { x * factor } # factor is kept alive by the lambda
end

double = make_multiplier(2)
triple = make_multiplier(3)
p [1, 2, 3].map(&double)
p [1, 2, 3].map(&triple)

# Several closures made in a loop each keep their own block variable.
handlers = (1..3).map { |i| -> { "handler #{i}" } }
p handlers.map(&:call)

# TRY IT: make `make_accumulator` that returns a lambda adding to a running
# total and giving the new total each time.
