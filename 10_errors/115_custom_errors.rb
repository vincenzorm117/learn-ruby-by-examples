# 115: Your own error classes
#
# Make your own error by subclassing StandardError. The class name says what
# went wrong, so callers can rescue exactly that. Errors are objects, so they
# can carry extra data. Grouping your errors under one base class lets
# callers rescue all of them at once.
#
# Run: ./run 115

class BankError < StandardError; end

class InsufficientFunds < BankError
  attr_reader :shortfall

  def initialize(shortfall)
    @shortfall = shortfall
    super("not enough money: #{shortfall} short") # the message
  end
end

class AccountFrozen < BankError
  def initialize(msg = "this account is frozen") = super
end

def withdraw(balance, amount, frozen: false)
  raise AccountFrozen if frozen
  raise InsufficientFunds.new(amount - balance) if amount > balance

  balance - amount
end

begin
  withdraw(50, 80)
rescue InsufficientFunds => e
  puts e.message
  puts "short by #{e.shortfall}"
end

begin
  withdraw(50, 10, frozen: true)
rescue BankError => e # catches either kind
  puts "bank error: #{e.message} (#{e.class})"
end

# raise ClassName, "message" also works when there is no extra data.
begin
  raise BankError, "system down"
rescue BankError => e
  puts e.message
end

# TRY IT: add a DailyLimitExceeded error with the limit as extra data.
