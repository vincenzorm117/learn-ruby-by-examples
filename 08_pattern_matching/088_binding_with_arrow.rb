# 088: Naming what matched with =>
#
# `pattern => name` checks the pattern, then gives the matched value a name.
# It is how you capture a value while also checking its type or range, or
# capture a whole array or hash that you also took apart.
#
# Run: ./run 88

def check_age(age)
  case age
  in 0..17 => minor then "#{minor} is under 18"
  in Integer => adult then "#{adult} is an adult"
  in String => text then "please give a number, not #{text.inspect}"
  end
end

puts check_age(12)
puts check_age(40)
puts check_age("forty")

case [1, [2, 3]]
in [first, [_, _] => pair]
  puts "first #{first}, and the pair #{pair.inspect}"
end

case { point: { x: 1, y: 2 } }
in { point: { x: Integer } => point }
  puts "point #{point}"
end

# TRY IT: in check_age, capture ages 65.. as `senior` before the Integer
# pattern.
