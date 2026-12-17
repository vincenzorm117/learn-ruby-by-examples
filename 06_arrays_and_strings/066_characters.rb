# 066: Characters and positions in a string
#
# `s[0]` gives the first character, as a one-character string. Ruby has no
# separate character type. Ranges and negative positions work as with arrays,
# and positions count characters, not bytes, so accented letters are safe.
#
# Run: ./run 66

word = "héllo"

p word[0]     # "h"
p word[1]     # "é"
p word[-1]    # "o"
p word[1..3]  # "éll"
p word[10]    # nil

p word.chars  # ["h", "é", "l", "l", "o"]
word.each_char { |c| print c.upcase, " " }
puts

# A string can be changed by position.
code = +"cat"
code[0] = "b"
p code # "bat"

# ord and chr convert between characters and their numbers.
p "A".ord   # 65
p 97.chr    # "a"

# TRY IT: print "racecar" == "racecar".reverse.
