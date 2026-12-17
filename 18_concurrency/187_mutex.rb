# 187: Mutex: one thread at a time
#
# A Mutex (mutual exclusion) is a lock. `synchronize` takes the lock, runs
# the block, and lets go, even if the block raises. Only one thread can hold
# the lock, so code inside synchronize never interleaves with itself.
#
# Run: ./run 187

count = 0
lock = Mutex.new

threads = 10.times.map do
  Thread.new do
    100.times do
      lock.synchronize do
        current = count
        sleep 0
        count = current + 1
      end
    end
  end
end
threads.each(&:join)
puts "expected 1000, got #{count}"

# Keep the lock inside the class that owns the data.
class BankAccount
  def initialize = (@balance = 0; @lock = Mutex.new)
  def deposit(amount) = @lock.synchronize { @balance += amount }
  def balance = @lock.synchronize { @balance }
end

account = BankAccount.new
5.times.map { Thread.new { 100.times { account.deposit(1) } } }.each(&:join)
p account.balance

# TRY IT: call lock.synchronize inside lock.synchronize. What happens?
