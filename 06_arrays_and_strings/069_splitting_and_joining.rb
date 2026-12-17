# 069: Splitting text into pieces
#
# `split` breaks a string into an array of pieces. With no argument it splits
# on runs of whitespace and ignores the ends. `lines` splits into lines, and
# `partition` cuts at the first match into three parts.
#
# Run: ./run 69

p "  the quick   brown fox ".split   # ["the", "quick", "brown", "fox"]
p "a,b,,c".split(",")                 # ["a", "b", "", "c"]
p "a,b,,c".split(",", 2)              # ["a", "b,,c"]: at most two pieces
p "abc".split("")                     # ["a", "b", "c"]

csv_line = "Ada, 36, London"
name, age, city = csv_line.split(",").map(&:strip)
puts "#{name} is #{age} and lives in #{city}"

poem = "roses are red\nviolets are blue\n"
p poem.lines        # ["roses are red\n", "violets are blue\n"]
p poem.lines.map(&:chomp) # chomp removes the newline

p "key=value=more".partition("=") # ["key", "=", "value=more"]

p %w[a b c].join(" | ")

# TRY IT: count the words in a sentence with split and size.
