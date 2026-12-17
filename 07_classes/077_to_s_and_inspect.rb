# 077: Printing your own objects
#
# `puts` and interpolation use `to_s`, and `p` uses `inspect` (lesson 005). By
# default they show the class and some internal details. Define them to show
# something better.
#
# Run: ./run 77

class Money
  def initialize(cents)
    @cents = cents
  end

  def to_s = format("$%.2f", @cents / 100.0)
  def inspect = "#<Money #{self}>"
end

price = Money.new(1999)
puts price             # $19.99
puts "Total: #{price}" # Total: $19.99
p price                # #<Money $19.99>
p [price, Money.new(5)]

# TRY IT: delete the inspect method and run again.
