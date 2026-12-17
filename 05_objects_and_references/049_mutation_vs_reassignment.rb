# 049: Changing an object or pointing at another
#
# `a = a + " world"` builds a new string and points `a` at it, so other names
# for the old string do not see the change. `a << " world"` changes the
# existing string, so every name sees it. Know which one you are doing.
#
# Run: ./run 49

original = "hi"
alias_name = original
original += "!"     # a new object; alias_name still points at the old one
p original, alias_name

original = +"hi" # + makes a changeable string: lesson 054
alias_name = original
original << "!"     # the same object, changed
p original, alias_name

numbers = [1, 2]
same = numbers
numbers += [3]      # a new list
p same              # [1, 2]

numbers = [1, 2]
same = numbers
numbers.concat([3]) # the same list, changed
p same              # [1, 2, 3]

# TRY IT: print object_id before and after `x += "!"` and `x << "!"`.
