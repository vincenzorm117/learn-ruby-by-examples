# 211: Reading input
#
# `gets` reads one line from standard input, including its newline, or gives
# nil at the end of input. `$stdin.each_line` loops over every line. Programs
# that read standard input work both when you type and when another program
# pipes text in.
#
# Run: ./run 211
# Or:  printf 'apple\nbanana\n' | ./run 211

print "What is your name? "
name = $stdin.gets&.chomp # chomp removes the newline; &. handles end of input
puts "Hello, #{name.nil? || name.empty? ? "stranger" : name}!"

puts "Now type some lines, then Ctrl-D (Ctrl-Z on Windows) to finish:"
count = 0
words = 0
$stdin.each_line do |line|
  count += 1
  words += line.split.size
end
puts "#{count} lines, #{words} words"

# TRY IT: pipe this file into it: ./run 211 < 22_programs/211_stdin.rb
