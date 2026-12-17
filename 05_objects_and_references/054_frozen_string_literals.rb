# frozen_string_literal: true

# 054: Frozen string literals
#
# The comment on the first line of this file makes every string literal in
# it frozen. That saves memory, because each literal is one shared object,
# and catches accidental changes. Many Ruby projects put it at the top of
# every file. A future Ruby will freeze literals by default.
#
# Run: ./run 54

greeting = "hello"
p greeting.frozen? # true

# "hello" << "!" # ERROR FrozenError: can't modify frozen String: "hello"

# Every "hello" in this file is now the same object.
p "hello".equal?("hello") # true

# To get a string you can change, ask for one with +, String.new or dup.
buffer = +"" # unary + gives an unfrozen copy if the string is frozen
buffer << "built "
buffer << "up"
p buffer

# Interpolated strings are new each time, so they are not frozen.
p "#{greeting}!".frozen? # false

# Without the comment, Ruby 4.0 still lets you change quoted text, but warns
# that this will stop working when run with warnings on (ruby -w). That is
# why earlier lessons wrote +"hello" for strings they were going to change.

# TRY IT: delete the first line and run the file with ruby -w, with the ERROR
# line uncommented.
