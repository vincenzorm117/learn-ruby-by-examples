# 180: Testing errors, and skipping tests
#
# `assert_raises` passes if the block raises the error you name, and gives
# you the error so you can check its message. `skip` marks a test as not
# ready yet, and Minitest reports it as skipped rather than failed.
#
# Run: ./run 180

require "minitest/autorun"

class Account
  attr_reader :balance

  def initialize(balance) = @balance = balance

  def withdraw(amount)
    raise ArgumentError, "amount must be positive" unless amount.positive?
    raise "insufficient funds" if amount > balance

    @balance -= amount
  end
end

class AccountTest < Minitest::Test
  def test_withdraw_reduces_balance
    account = Account.new(100)
    account.withdraw(30)
    assert_equal 70, account.balance
  end

  def test_rejects_negative_amounts
    error = assert_raises(ArgumentError) { Account.new(100).withdraw(-5) }
    assert_equal "amount must be positive", error.message
  end

  def test_rejects_overdrafts
    assert_raises(RuntimeError) { Account.new(10).withdraw(50) }
  end

  def test_interest
    skip "interest is not written yet"
  end
end

# TRY IT: run with -v (see lesson 179) to see which test was skipped.
