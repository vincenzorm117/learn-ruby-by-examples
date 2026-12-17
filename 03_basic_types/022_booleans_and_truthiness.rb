# 022: true, false and truthiness
#
# Ruby has `true` and `false`, but an `if` accepts any value. Only `false` and
# `nil` count as false. Everything else is "truthy", including 0, empty text
# and empty lists, which surprises people coming from other languages.
#
# Run: ./run 22

# each runs the code below once for every value in the list (lesson 060).
[true, false, nil, 0, "", [], "false"].each do |value|
  if value
    puts "#{value.inspect} is truthy"
  else
    puts "#{value.inspect} is falsy"
  end
end

# Comparisons produce true or false.
p 3 > 2
p 3 == 4
p (3 > 2).class # TrueClass

# ! turns any value into the opposite boolean, and !! into its own boolean.
p !nil  # true
p !!0   # true

# TRY IT: check whether 0.0 and :false are truthy.
