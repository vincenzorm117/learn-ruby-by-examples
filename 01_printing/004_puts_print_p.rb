# 004: puts, print and p
#
# `puts` adds a newline unless the text already ends with one. `print` adds
# nothing. `p` prints a value the way a programmer would write it, which is
# handy for looking at what a variable really holds.
#
# Run: ./run 4

print "no newline, "
print "so this continues the line\n"

puts "one", "two" # puts prints each argument on its own line

puts "hello" # hello
p "hello"    # "hello", with quotes, so you can see it is a string

puts nil     # an empty line
p nil        # nil

# Parentheses around the arguments are optional. Both lines are the same.
puts("with parentheses")
puts "without parentheses"

# TRY IT: try `puts ""` and `p ""`. Which one tells you more?
