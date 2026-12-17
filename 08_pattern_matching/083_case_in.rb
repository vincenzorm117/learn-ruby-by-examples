# 083: Pattern matching with case and in
#
# `case value in pattern` tests the value against each pattern in turn and
# runs the first one that matches. A pattern can be a plain value, a class, a
# range, or (in the next lessons) the shape of an array or hash, with names
# that capture parts of it.
#
# Run: ./run 83

def describe(value)
  case value
  in 0 then "zero"
  in Integer then "a whole number"
  in Float then "a decimal"
  in "" then "empty text"
  in String then "some text"
  in nil then "nothing"
  in x then "something else: #{x.inspect}" # a bare name matches anything
  end
end

puts describe(0)
puts describe(42)
puts describe(1.5)
puts describe("")
puts describe("hi")
puts describe(nil)
puts describe(:sym)

# TRY IT: move the `in Integer` line above `in 0`. What changes?
