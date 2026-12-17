# 036: && and || give back one of their values
#
# `a || b` gives `a` if it is truthy, otherwise `b`, so it supplies defaults.
# `a && b` gives `a` if it is falsy, otherwise `b`. Both stop as soon as they
# know the answer. `cond ? x : y` is a one-line if.
#
# Run: ./run 36

p nil || "default"  # "default"
p "set" || "default" # "set"
p nil && "never"    # nil
p 1 && 2            # 2

name = nil
name ||= "guest"     # x ||= y means x || (x = y)
p name

age = 20
puts age >= 18 ? "adult" : "minor"

# The words `and`, `or` and `not` also exist, but bind more loosely than
# `=`, which leads to surprises. Use them only for control flow, or not at all.
result = true and false
p result # true! It means (result = true) and false

# TRY IT: what do `false || nil` and `0 || 1` give?
