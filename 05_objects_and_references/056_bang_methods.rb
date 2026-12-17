# 056: Methods ending in !
#
# Many methods come in two forms. `upcase` gives you a new string, and
# `upcase!` changes the string itself. The ! means "be careful: this version
# is the surprising one", which is usually the one that changes its object.
#
# Run: ./run 56

name = +"ada" # + makes a changeable string: lesson 054
p name.upcase # "ADA"
p name        # "ada": unchanged

name.upcase!
p name        # "ADA"

# A trap: many ! methods give back nil when there was nothing to change, so
# do not chain them or use their result.
p (+"ADA").upcase! # nil
p (+"ada").upcase! # "ADA"

list = [3, 1, 2, 1]
list.sort!
list.uniq!
p list

# Not every method that changes its object has a !: <<, push, concat and
# clear change things without one. The ! only marks the riskier of a pair.

# TRY IT: try "  x  ".strip and "  x  ".strip!, and compare the string after.
