# 037: case and when
#
# `case` compares one value against several, using the `===` operator, which
# means "matches". For numbers and text, that is ==. A range matches values
# inside it, a class matches its instances, and a pattern matches text.
#
# Run: ./run 37

def grade(score)
  case score
  when 90.. then "A"
  when 80...90 then "B"
  when 70...80 then "C"
  else "F"
  end
end

puts grade(95), grade(85), grade(12)

def kind(value)
  case value
  when Integer, Float then "a number"
  when String then "some text"
  when nil then "nothing"
  else "something else"
  end
end

puts kind(3.5), kind("hi"), kind(nil), kind([])

# Without a value after `case`, each `when` is a condition of its own.
x = 7
case
when x < 0 then puts "negative"
when x.odd? then puts "positive and odd"
end

# TRY IT: add `when "", " " then "blank"` to kind, above the String case.
