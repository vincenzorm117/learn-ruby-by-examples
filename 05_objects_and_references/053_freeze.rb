# 053: Freezing objects
#
# `freeze` makes an object unchangeable from then on, and any attempt to
# change it raises a FrozenError. There is no unfreeze: make a changeable copy
# with dup instead. Freezing is shallow, like dup.
#
# Run: ./run 53

name = "Ada".freeze
p name.frozen? # true
p name.upcase  # "ADA": a new string, so this is fine

# name << "!" # ERROR FrozenError: can't modify frozen String: "Ada"

list = [+"a", +"b"].freeze # + makes changeable strings: lesson 054
# list << "c" # ERROR FrozenError: can't modify frozen Array: ["a", "b"]
list[0] << "!" # the strings inside are not frozen
p list

# Numbers, symbols, nil, true and false are always frozen.
p 42.frozen?, :sym.frozen?, nil.frozen?

# A frozen object still lets you point the variable elsewhere.
name = "Grace"
p name

# TRY IT: freeze every string in the list as well, with list.each(&:freeze).
