# 068: Searching and replacing in text
#
# Strings can be searched for text or for a pattern (a regular expression,
# lesson 072). `sub` replaces the first match and `gsub` replaces them all.
#
# Run: ./run 68

text = "the cat sat on the mat"

p text.include?("cat")       # true
p text.start_with?("the")    # true
p text.end_with?("mat")      # true
p text.index("at")           # 5
p text.count("a")            # 3: counts characters from the set

p text.sub("the", "a")       # "a cat sat on the mat"
p text.gsub("at", "og")      # "the cog sog on the mog"
p text.tr("aeiou", "*")      # each vowel becomes *
p text.delete("aeiou")       # vowels removed

p text.scan(/\w+at/)         # ["cat", "sat", "mat"]
p text =~ /s.t/              # 8: where the pattern first matches

# TRY IT: replace every "the" with "THE" using gsub.
