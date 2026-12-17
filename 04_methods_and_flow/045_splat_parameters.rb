# 045: Any number of arguments
#
# A parameter with `*` collects any number of positional arguments into a
# list, and `**` collects keyword arguments into a hash. Going the other way,
# `*list` in a call spreads a list out into separate arguments.
#
# Run: ./run 45

def total(*numbers)
  numbers.sum
end

puts total
puts total(1, 2, 3)

def tag(name, **attributes)
  attrs = attributes.map { |key, value| " #{key}=\"#{value}\"" }.join
  "<#{name}#{attrs}>"
end

puts tag("br")
puts tag("a", href: "/home", class: "nav")

values = [4, 5, 6]
puts total(*values) # the same as total(4, 5, 6)

# A bare * or ** passes the arguments on to another method without naming
# them.
def loud_total(*) = "TOTAL: #{total(*)}"
puts loud_total(1, 2)

# TRY IT: write a method that takes a first name, then any number of middle
# names, and prints them all.
