# 008: Printing errors with warn
#
# A program has two output streams. Normal output goes to standard output,
# and messages about problems go to standard error, so they still show up
# when the normal output is sent to a file. `warn` prints to standard error.
#
# Run: ./run 8
# Then try: ./run 8 > out.txt   (only the warning reaches the screen)

puts "This is normal output."
warn "This is a warning."
$stderr.puts "This also goes to standard error."
$stdout.puts "And this is the same as plain puts."

# TRY IT: run with `./run 8 2> /dev/null` to hide standard error instead.
