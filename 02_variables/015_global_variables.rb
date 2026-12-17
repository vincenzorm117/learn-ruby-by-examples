# 015: Global variables
#
# A name that starts with `$` is a global variable, visible everywhere in the
# program. Ruby predefines a few, such as $PROGRAM_NAME and $stdout. Writing
# your own is rarely a good idea, because any code anywhere can change them.
#
# Run: ./run 15

puts "This program is #{$PROGRAM_NAME}"
puts "Ruby version: #{RUBY_VERSION}" # a constant, also predefined

$counter = 0

# A method cannot see the ordinary variables around it (lesson 141), but it
# can see globals.
def bump
  $counter += 1
end

bump
bump
puts "counter: #{$counter}"

# An unset global is nil rather than an error (ruby -w warns about it).
p $never_assigned

# TRY IT: rename $counter to counter (no $) in all three places, and read the
# error.
