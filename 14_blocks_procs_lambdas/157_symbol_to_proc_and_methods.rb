# 157: &:name and method objects
#
# `&:upcase` turns the symbol into a block that calls upcase on its argument,
# which is the short way to write `{ |x| x.upcase }`. `method(:name)` gives a
# Method object for an existing method, which can also be passed with &.
#
# Run: ./run 157

p %w[a b c].map(&:upcase)  # { |s| s.upcase }
p [1, 2, 3, 4].select(&:even?)

def shout(text) = "#{text.upcase}!"

p %w[hi bye].map(&method(:shout))

m = 5.method(:+)
p m.call(3)          # 8
p [1, 2, 3].map(&m)  # [6, 7, 8]
p m.owner, m.arity

p :upcase.to_proc.call("x") # what &:upcase does behind the scenes

%w[one two].each(&method(:puts))

# TRY IT: use &method(:Integer) to convert ["1", "2"] into numbers.
