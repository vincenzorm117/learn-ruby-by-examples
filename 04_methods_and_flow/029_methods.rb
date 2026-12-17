# 029: Defining methods
#
# `def` defines a method, Ruby's name for a function, and `end` closes it.
# Call it by its name. A method must be defined before the line that calls it
# runs, because Ruby reads and runs the file from top to bottom.
#
# Run: ./run 29

def greet
  puts "Hello from a method!"
end

greet
greet

# Method names are snake_case, like variables. They may end in ? when they
# answer yes or no, or in ! when they are the "dangerous" version of another
# method (lesson 056).
def ready?
  true
end

p ready?

# say_goodbye # ERROR NameError: undefined local variable or method 'say_goodbye'

def say_goodbye
  puts "Goodbye!"
end

# TRY IT: uncomment the ERROR line, then move it below the def.
