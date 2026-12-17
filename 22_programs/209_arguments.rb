# 209: Command-line arguments
#
# The words after the program's name on the command line arrive in ARGV, an
# array of strings. $PROGRAM_NAME holds the program's own name. Arguments are
# always text, so convert them yourself.
#
# Run: ./run 209 Ada 3

puts "program: #{$PROGRAM_NAME}"
puts "arguments: #{ARGV.inspect}"

name = ARGV[0] || "world"
times = Integer(ARGV[1] || "1", exception: false) || 1

times.times { puts "Hello, #{name}!" }

# TRY IT: run ./run 209 "Ada Lovelace" 2 and ./run 209 Ada lots.
