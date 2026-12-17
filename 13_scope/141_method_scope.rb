# 141: Methods start with a clean slate
#
# A `def` starts a new scope: inside it, the local variables from outside do
# not exist, and its own locals vanish when it returns. Pass in what a method
# needs as arguments. (Blocks are different: the next lesson.)
#
# Run: ./run 141

greeting = "hello"

def shout(text)
  result = text.upcase # result exists only inside shout
  result
end

puts shout(greeting)

def try_to_see_outside
  greeting # not the outer greeting: there is no such variable in here
end

# try_to_see_outside # ERROR NameError: undefined local variable or method 'greeting'
# puts result # ERROR NameError: undefined local variable or method 'result'

# The same goes for class and module bodies: each starts fresh.
x = 1
class Example
  p defined?(x) # nil
end
p x # 1: still there outside the class

# TRY IT: make try_to_see_outside work by giving it a parameter.
