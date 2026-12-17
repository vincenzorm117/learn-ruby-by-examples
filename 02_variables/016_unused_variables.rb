# 016: Unused variables and underscores
#
# Run Ruby with -w and it warns about mistakes it can spot, such as a
# variable that is given a value and then never used. Starting a name with an
# underscore says "I know this is unused", and silences the warning.
#
# Run: ruby -w 02_variables/016_unused_variables.rb

def area(width, height)
  result = width * height
  unused = "this is never read" # warning: assigned but unused variable - unused
  result
end

def first_of_pair(pair)
  first, _second = pair # only the first is wanted
  first
end

puts area(3, 4)
puts first_of_pair([7, 8])

# A plain _ is a name too, for values you will never look at.
_, last = [1, 2]
puts last

# TRY IT: rename `unused` to `_unused` and run with -w again.
