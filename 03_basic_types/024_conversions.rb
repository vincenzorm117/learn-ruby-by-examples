# 024: Converting between types
#
# `to_i`, `to_f`, `to_s` and `to_sym` convert values and never fail: when the
# text is not a number, to_i quietly answers 0. The capitalised methods
# Integer() and Float() are strict, and raise an error instead.
#
# Run: ./run 24

p "42".to_i       # 42
p "42abc".to_i    # 42: reads as far as it can
p "abc".to_i      # 0
p "3.9".to_f      # 3.9
p 3.9.to_i        # 3: drops the fraction
p 42.to_s         # "42"
p 42.to_f         # 42.0

p Integer("42")     # 42
p Integer("ff", 16) # 255
p Float("1e3")      # 1000.0
p Integer("abc", exception: false) # nil, instead of an error

# p Integer("42abc") # ERROR ArgumentError: invalid value for Integer(): "42abc"
# p "5" + 5 # ERROR TypeError: no implicit conversion of Integer into String

# TRY IT: what do "  42  ".to_i and Integer("  42  ") give?
