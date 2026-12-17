# 048: Variables refer to objects
#
# A variable does not hold an object, it refers to one. `b = a` makes a second
# name for the same object, and copies nothing. Change the object through one
# name, and the other name sees the change. `object_id` shows which object a
# name refers to.
#
# Run: ./run 48

# The + in front makes a string that may be changed. Lesson 054 explains why
# a future Ruby will not let you change plain quoted text.
a = +"hello"
b = a

p a.object_id == b.object_id # true: one object, two names
p a.equal?(b)                # true, the same question

b << " world" # << changes the string in place
puts a        # hello world: a sees the change

list = [1, 2]
other = list
other.push(3)
p list # [1, 2, 3]

# TRY IT: after the first line, add `c = "hello"`. Is c the same object as a?
