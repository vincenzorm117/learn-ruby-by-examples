# 188: Queues: passing work between threads
#
# A Thread::Queue is a list that threads can share safely. `push` adds to
# it, and `pop` takes from it, waiting if it is empty. `close` says no more
# will come, and then pop gives nil once the queue is empty. This is the
# simplest safe way for threads to talk.
#
# Run: ./run 188

jobs = Thread::Queue.new
results = Thread::Queue.new

workers = 3.times.map do |id|
  Thread.new do
    while (n = jobs.pop) # nil once the queue is closed and empty
      results << "worker #{id}: #{n} squared is #{n * n}"
    end
  end
end

(1..6).each { jobs << it }
jobs.close
workers.each(&:join)
results.close

puts results.pop until results.empty?

# TRY IT: add a sleep(rand / 10) in the worker, and watch the order change.
