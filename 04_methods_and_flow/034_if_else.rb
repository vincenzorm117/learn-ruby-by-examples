# 034: if, elsif and else
#
# `if` runs code when a condition is truthy. Add `elsif` (note the spelling)
# for more conditions, and `else` for when none matched. `end` closes it.
# Parentheses around the condition are not needed.
#
# Run: ./run 34

def describe(temperature)
  if temperature < 0
    "freezing"
  elsif temperature < 15
    "cold"
  elsif temperature < 25
    "pleasant"
  else
    "hot"
  end
end

[-5, 10, 20, 30].each { |t| puts "#{t}: #{describe(t)}" }

# Combine conditions with && (and), || (or) and ! (not).
age = 30
member = true
if age >= 18 && member
  puts "welcome in"
end

# TRY IT: add an "unbearable" case for 40 degrees and above.
