# 033: Everything has a value
#
# In Ruby almost everything is an expression that produces a value: an `if`,
# a `case`, a `begin ... end` block and even a method definition. That is why
# the last line of a method can be an `if`.
#
# Run: ./run 33

total = begin
  a = 10
  b = 20
  a + b # the value of the whole block
end
p total

defined = def helper = 42
p defined # :helper: `def` produces the method's name as a symbol

p (x = 5) # an assignment has the value assigned
p x

# Several statements can share a line if separated by ;
a = 1; b = 2; p a + b

# TRY IT: what value does `while false; end` produce? Print it.
