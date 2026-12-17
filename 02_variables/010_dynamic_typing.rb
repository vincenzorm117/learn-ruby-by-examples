# 010: Values have types, variables do not
#
# A variable is only a name for a value. The value has a type (Ruby calls it
# a class), but the variable can be given a value of a different type at any
# time. Ruby checks types while the program runs, not before.
#
# Run: ./run 10

thing = 42
puts "#{thing.inspect} is an #{thing.class}"

thing = "forty-two"
puts "#{thing.inspect} is a #{thing.class}"

thing = [4, 2]
puts "#{thing.inspect} is an #{thing.class}"

# Each value knows what it can do. Asking a value to do something its class
# cannot do is an error, found only when that line runs.
puts "abc".length
# puts 42.length # ERROR NoMethodError: undefined method 'length' for an instance of Integer

# TRY IT: put the ERROR line inside `if false ... end`. Does the program still
# run? Why?
