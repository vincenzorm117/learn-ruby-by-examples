# 067: Strings are UTF-8
#
# A string is a sequence of bytes with an encoding that says how to read
# them. Ruby source and strings are UTF-8 by default, where a character can
# take 1 to 4 bytes. `length` counts characters, `bytesize` counts bytes.
#
# Run: ./run 67

word = "naïve"
p word.encoding  # #<Encoding:UTF-8>
p word.length    # 5
p word.bytesize  # 6: ï takes two bytes
p word.bytes     # the bytes themselves

flag = "🇳🇴"
p flag.length    # 2: two code points...
p flag.grapheme_clusters.length # 1: ...that show as one symbol

# Text read from outside may not be valid UTF-8.
bad = "abc\xFF"
p bad.valid_encoding?  # false
p bad.scrub("?")       # "abc?"

p "été".unicode_normalize(:nfd).length # 5: e + accent, as separate code points

# TRY IT: print "😀".bytes and "😀".length.
