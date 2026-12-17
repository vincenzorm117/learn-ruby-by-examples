# 047: Everything is an object
#
# Every value in Ruby is an object: numbers, text, nil, true, even classes.
# Each object has a class, and the class decides which methods it answers.
# `3 + 4` is really a method call, `3.+(4)`.
#
# Run: ./run 47

p 3.class          # Integer
p nil.class        # NilClass
p true.class       # TrueClass
p Integer.class    # Class: classes are objects too

p 3.+(4)           # 7: operators are methods
p 3.respond_to?(:upcase) # false
p "x".respond_to?(:upcase) # true

p 3.methods.size   # how many methods an Integer answers
p 3.methods.grep(/even|odd/) # the ones with even or odd in their name

p Integer.ancestors.first(4) # where Integer gets its methods from

# TRY IT: print nil.methods.size and "".methods.size.
