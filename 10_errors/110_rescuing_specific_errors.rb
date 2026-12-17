# 110: Rescuing particular errors
#
# Name a class after `rescue` to handle only that kind of error. Other errors
# carry on up. Several rescue clauses are checked in order, and one clause
# can name several classes. Rescue only what you know how to handle.
#
# Run: ./run 110

def parse_ratio(text)
  a, b = text.split("/")
  Integer(a) / Integer(b)
rescue ZeroDivisionError
  "cannot divide by zero"
rescue ArgumentError, TypeError => e
  "bad input (#{e.class})"
end

p parse_ratio("6/3")   # 2
p parse_ratio("6/0")   # "cannot divide by zero"
p parse_ratio("6/x")   # "bad input (ArgumentError)"
p parse_ratio("6")     # "bad input (TypeError)": Integer(nil)

# An error class also catches its subclasses. ZeroDivisionError is a kind of
# StandardError, so this rescues it.
begin
  1 / 0
rescue StandardError => e
  p e.class.ancestors.take(3)
end

# TRY IT: remove the ZeroDivisionError clause. What does "6/0" give now?
