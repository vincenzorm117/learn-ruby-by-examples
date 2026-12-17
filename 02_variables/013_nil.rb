# 013: nil, the value for "nothing"
#
# `nil` is Ruby's value for "no value here". It is an object like any other,
# of class NilClass. Many things answer nil when they have nothing to give,
# such as a variable declared but given no useful value.
#
# Run: ./run 13

middle_name = nil
p middle_name
p middle_name.nil?
p middle_name.class

# Interpolating nil gives empty text.
puts "Middle name: [#{middle_name}]"

# Looking past the end of a list gives nil, not an error.
p [1, 2, 3][10]

# `defined?` tells you whether a name exists at all, without failing.
p defined?(middle_name) # "local-variable"
p defined?(nothing_here) # nil

# middle_name.upcase # ERROR NoMethodError: undefined method 'upcase' for nil

# TRY IT: change middle_name to "Augusta" and run it again.
