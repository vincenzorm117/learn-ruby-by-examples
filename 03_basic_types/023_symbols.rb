# 023: Symbols
#
# A symbol such as `:pending` is a name, used as a label rather than as text.
# The same symbol is always the very same object, which makes symbols cheap to
# compare. They are used for hash keys, method names and fixed sets of
# options.
#
# Run: ./run 23

status = :pending
p status
p status == :pending # true

# Every :pending is the same object. Two equal strings can be two objects.
p :pending.equal?(:pending)  # true
p "pending".equal?("pending") # false

p :pending.to_s     # "pending"
p "done".to_sym     # :done
p :pending.length   # 7: symbols have some string methods

# :pending.upcase! # ERROR NoMethodError: undefined method 'upcase!' for an instance of Symbol

# TRY IT: print :"hello world". Symbols can contain spaces when quoted.
