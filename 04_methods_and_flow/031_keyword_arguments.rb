# 031: Keyword arguments
#
# A parameter written with a colon, `name:`, is passed by name rather than by
# position, so calls say what each value means. Without a default it is
# required, and with one it is optional. Callers can give keywords in any
# order.
#
# Run: ./run 31

def make_coffee(size:, milk: false, sugar: 0)
  puts "a #{size} coffee, #{milk ? "with" : "without"} milk, #{sugar} sugar"
end

make_coffee(size: "small")
make_coffee(sugar: 2, size: "large", milk: true)

# Positional and keyword parameters can be mixed, positional ones first.
def repeat(text, times: 2)
  text * times
end

puts repeat("ab")
puts repeat("ab", times: 3)

# When a variable has the same name as the keyword, you can leave out the
# value. `size:` alone means `size: size`.
size = "medium"
make_coffee(size:)

# make_coffee(milk: true) # ERROR ArgumentError: missing keyword: :size
# make_coffee(size: "small", cream: true) # ERROR ArgumentError: unknown keyword: :cream

# TRY IT: call repeat("ab", 3). Why does it fail?
