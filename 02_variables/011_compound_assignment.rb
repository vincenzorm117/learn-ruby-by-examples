# 011: Updating a variable with += and friends
#
# `x += 1` is short for `x = x + 1`, and the same goes for -=, *=, /=, **=
# and others. Ruby has no ++ or -- operators.
#
# Run: ./run 11

score = 10
score += 5
score *= 2
score -= 1
puts score # 29

greeting = "Hello"
greeting += ", world"
puts greeting

# x ||= value sets x only if it is nil or false. Lesson 036 explains why.
nickname = nil
nickname ||= "friend"
nickname ||= "someone else" # already set, so nothing changes
puts nickname

# score++ # ERROR SyntaxError: there is no ++ in Ruby

# TRY IT: start with 2 and use **= three times. What do you get?
