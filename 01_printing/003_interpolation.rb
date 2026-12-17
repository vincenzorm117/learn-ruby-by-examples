# 003: Putting values inside text
#
# Inside double quotes, `#{...}` runs the Ruby code between the braces and
# puts its result into the text. This is called interpolation. Single quotes
# make a plain string, where `#{...}` is left as it is.
#
# Run: ./run 3

name = "Ada"
puts "Hello, #{name}!"
puts "2 plus 3 is #{2 + 3}"
puts "Shouting: #{name.upcase}"

puts 'Single quotes: #{name}'

# A backslash in front of # turns interpolation off in double quotes too.
puts "\#{} is how you interpolate"

# TRY IT: put a calculation with your age inside the braces, such as
# "next year I will be #{36 + 1}".
