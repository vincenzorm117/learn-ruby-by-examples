# 030: Parameters
#
# Name the parameters in parentheses after the method name. Any value can be
# passed for any parameter, since parameters have no types. A parameter can
# have a default, used when the caller leaves that argument out.
#
# Run: ./run 30

def greet(name, greeting = "Hello")
  puts "#{greeting}, #{name}!"
end

greet("Ada")
greet("Grace", "Welcome")
greet "Linus" # parentheses are optional when calling

# A default can use earlier parameters.
def box(width, height = width)
  puts "#{width} by #{height}"
end

box(3)
box(3, 5)

# greet # ERROR ArgumentError: wrong number of arguments (given 0, expected 1..2)

# TRY IT: give `name` a default too, and call greet with no arguments.
