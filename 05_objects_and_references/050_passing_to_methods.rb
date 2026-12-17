# 050: Passing objects to methods
#
# A method's parameter is one more name for the caller's object. The method
# can change the object, and the caller will see it. But giving the parameter
# a new value only moves the method's own name, never the caller's.
#
# Run: ./run 50

def shout!(text)
  text.upcase! # changes the caller's string
end

def replace(text)
  text = "something else" # only moves the local name
  text
end

word = +"hello" # + makes a changeable string: lesson 054
shout!(word)
p word # "HELLO"

replace(word)
p word # still "HELLO"

# Numbers, symbols, nil, true and false cannot be changed at all, so a
# method can never change them for the caller.
def bump(n)
  n += 1
end

count = 1
bump(count)
p count # 1

# TRY IT: write a method that adds an element to a list passed in, and check
# that the caller's list grew.
