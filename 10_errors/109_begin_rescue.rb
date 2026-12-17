# 109: Handling errors with rescue
#
# Put code that may fail between `begin` and `rescue`. If it raises, Ruby
# jumps to the rescue part, with the exception in the variable after `=>`.
# The program then carries on after `end`.
#
# Run: ./run 109

def withdraw(balance, amount)
  raise "not enough money" if amount > balance

  balance - amount
end

begin
  puts withdraw(100, 300)
  puts "skipped, because the line above raised"
rescue => e
  puts "Could not withdraw: #{e.message}"
  puts "It was a #{e.class}"
end

puts "the program goes on"

# begin ... end is an expression, so rescue can supply a value.
result = begin
  Integer("abc")
rescue
  0
end
p result

# TRY IT: change 300 to 30 and run it again.
