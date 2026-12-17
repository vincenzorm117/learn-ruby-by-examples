# 072: Regular expressions
#
# A regular expression (regex), written between slashes, describes a pattern
# of text. `=~` and `match?` test for a match, and `match` gives the parts
# that matched. Named groups, `(?<name>...)`, label the parts.
#
# Run: ./run 72

p "2026-12-17".match?(/\A\d{4}-\d{2}-\d{2}\z/) # true: \d is a digit

m = "Order 42 for Ada".match(/Order (\d+) for (\w+)/)
p m[0]  # "Order 42 for Ada": the whole match
p m[1]  # "42"
p m[2]  # "Ada"

date = "2026-12-17".match(/(?<year>\d+)-(?<month>\d+)-(?<day>\d+)/)
p date[:year], date[:month]

p "no digits here".match(/\d+/) # nil when nothing matches

# scan finds all matches; gsub can use a block to compute each replacement.
p "a1b22c333".scan(/\d+/)                    # ["1", "22", "333"]
p "a1b22c333".gsub(/\d+/) { |d| d.length.to_s } # "a1b2c3"

# A /i after the pattern ignores case.
p "RUBY" =~ /ruby/i # 0

# TRY IT: write a pattern that matches a time like "09:45" and get the hour
# and minute with named groups.
