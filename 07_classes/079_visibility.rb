# 079: Public, private and protected methods
#
# Methods are public by default. Methods below `private` can only be called
# without an object in front, so only from inside the object itself. A
# `protected` method can also be called on other objects of the same class.
#
# Run: ./run 79

class Account
  def initialize(balance)
    @balance = balance
  end

  def richer_than?(other)
    balance > other.balance # protected lets us read other's balance
  end

  def summary = "Balance: #{formatted}"

  protected

  attr_reader :balance

  private

  def formatted = format("%.2f", @balance)
end

a = Account.new(100)
b = Account.new(50)
p a.richer_than?(b) # true
puts a.summary

# a.formatted # ERROR NoMethodError: private method 'formatted' called for an instance of Account
# a.balance # ERROR NoMethodError: protected method 'balance' called for an instance of Account

# `private` can also take a method name: private def helper ... end

# TRY IT: make `summary` private too. How can anything use it then?
