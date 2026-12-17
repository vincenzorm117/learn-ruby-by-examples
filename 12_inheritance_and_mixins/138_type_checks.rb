# 138: Checking types when you must
#
# Prefer duck typing, but sometimes you need to know a class. `is_a?` (also
# called kind_of?) counts subclasses and modules, `instance_of?` wants the
# exact class, and `===` on a class is what case/when and patterns use.
#
# Run: ./run 138

p 5.is_a?(Integer)     # true
p 5.is_a?(Numeric)     # true: Integer < Numeric
p 5.is_a?(Comparable)  # true: Integer includes Comparable
p 5.instance_of?(Numeric) # false: not exactly Numeric

p Integer === 5        # true: "is 5 one of you?"
p (1..10) === 5        # true
p(/ab/ === "cab")      # true

p Integer < Numeric    # true: compare classes themselves
p Integer <= Integer   # true
p String < Numeric     # nil: not related

def double(value)
  case value
  when Numeric then value * 2
  when String then value * 2
  else raise TypeError, "cannot double a #{value.class}"
  end
end

p double(4), double("ab")

# TRY IT: what do 5.is_a?(Object) and nil.is_a?(Object) give?
