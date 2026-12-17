# 108: raise: stopping with an error
#
# When something goes wrong that the code cannot handle, `raise` an error.
# It is an object, called an exception, that travels up through the methods
# that were called until something handles it. If nothing does, the program
# stops and prints the error and where it happened.
#
# This program fails on purpose.
#
# Run: ./run 108

def withdraw(balance, amount)
  raise "not enough money" if amount > balance # a RuntimeError

  balance - amount
end

puts withdraw(100, 30)
puts withdraw(100, 300) # the program stops here
puts "this line never runs"

# TRY IT: read the backtrace. Which line numbers does it list, and why two?
