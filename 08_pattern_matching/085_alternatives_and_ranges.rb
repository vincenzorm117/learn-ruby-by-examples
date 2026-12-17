# 085: Several values in one pattern
#
# `|` joins patterns: the value matches if any of them matches. Ranges match
# values inside them, and classes match their instances. They mix freely.
#
# Run: ./run 85

def classify(n)
  case n
  in 0 then "zero"
  in 1 | 2 | 3 then "a few"
  in 4..9 then "several"
  in Integer if n < 0 then "negative" # `if` adds a condition: lesson 089
  in Integer then "many"
  in Float | Rational then "not whole"
  end
end

[0, 2, 7, -1, 100, 2.5].each { |n| puts "#{n}: #{classify(n)}" }

def weekend?(day) =
  case day
  in :saturday | :sunday then true
  else false
  end

p weekend?(:sunday), weekend?(:monday)

# TRY IT: add a pattern for the numbers 10 to 99, written as 10..99.
