# 190: Waiting for a condition
#
# A ConditionVariable lets a thread sleep until another thread says that
# something has changed. `wait` releases the mutex while sleeping, and
# `signal` wakes one waiting thread (`broadcast` wakes all). Always wait in a
# loop that checks the condition again.
#
# Run: ./run 190

lock = Mutex.new
ready = ConditionVariable.new
data = nil

consumer = Thread.new do
  lock.synchronize do
    ready.wait(lock) while data.nil? # sleeps, and lets go of the lock
    puts "consumer got: #{data}"
  end
end

sleep 0.1 # the consumer is now waiting
lock.synchronize do
  data = "the report"
  ready.signal
end

consumer.join

# A Queue (lesson 188) does all this for you, and is usually the better
# choice. Condition variables are what queues are built from.

# TRY IT: start two consumers, and use broadcast instead of signal.
