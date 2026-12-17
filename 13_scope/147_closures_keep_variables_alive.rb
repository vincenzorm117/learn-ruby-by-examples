# 147: Captured variables outlive their scope
#
# A block that is kept, as a Proc (lesson 153), holds on to the variables it
# can see. They stay alive as long as the block does, even after the method
# that made them has returned. Each call of the method makes a new set.
#
# Run: ./run 147

def make_counter
  count = 0
  increment = -> { count += 1 } # a lambda: a block kept as an object
  current = -> { count }
  [increment, current]
end

increment, current = make_counter
increment.call
increment.call
p current.call # 2: both lambdas share the same count

other_increment, other_current = make_counter
other_increment.call
p other_current.call # 1: a separate count
p current.call       # still 2

# This is also why a long-lived block can keep large objects in memory: it
# keeps everything it can see.

# TRY IT: add a `reset` lambda to make_counter that sets count back to 0.
