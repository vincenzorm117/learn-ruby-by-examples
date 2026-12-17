# 064: Strings
#
# A String holds text. Strings have many methods for changing case, removing
# spaces, checking content and more. Most give back a new string, and have a
# ! version that changes the string itself.
#
# Run: ./run 64

text = "  Hello, Ruby!  "

p text.length
p text.strip      # "Hello, Ruby!"
p text.upcase
p text.downcase
p text.swapcase
p "ruby".capitalize # "Ruby"
p "ruby".reverse
p "ha" * 3          # "hahaha"
p "".empty?
p "a,b".size        # 3

# Escape sequences work in double quotes only.
puts "tab:\tend"
puts "new\nline"
puts 'single: \t \n' # printed as written

p "apple" < "banana" # true: compared letter by letter
p "abc".eql?("abc")  # true

# TRY IT: print "Hello".center(11, "*").
