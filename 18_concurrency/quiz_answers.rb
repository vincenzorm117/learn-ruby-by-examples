# Worked answers for quiz 18: Concurrency
#
# There is often more than one good answer. If the checks pass, yours is fine.

Warning[:experimental] = false # given: hides the Ractor warning

# 1. Start one thread per element that runs the block on it, and produce the
# results in the same order as the list. (Lesson 184)
def parallel_map(list, &block)
  list.map { |item| Thread.new { block.call(item) } }.map(&:value)
end

# 2. Produce true if the thread finishes within the given number of seconds,
# and false if it is still running. Hint: join takes a time limit. (Lesson
# 183)
def finishes_within?(thread, seconds)
  !thread.join(seconds).nil?
end

# 3. Produce the thread's value, or "failed: MESSAGE" if the thread raised.
# (Lesson 184)
def value_or_failure(thread)
  thread.value
rescue => e
  "failed: #{e.message}"
end

class SafeCounter
  # 4. Start at 0, with a Mutex to protect the count. (Lesson 187)
  def initialize
    @count = 0
    @lock = Mutex.new
  end

  # 5. Add one to the count, safely even when many threads call it at once.
  # (Lesson 187)
  def increment
    @lock.synchronize { @count += 1 }
  end

  # 6. Produce the count. (Lesson 187)
  def value
    @lock.synchronize { @count }
  end
end

# 7. Take items from the queue until it is closed and empty, and produce
# them as a list. (Lesson 188)
def drain(queue)
  items = []
  while (item = queue.pop)
    items << item
  end
  items
end

# 8. Square the numbers using the given number of worker threads that take
# numbers from a shared Thread::Queue. Produce the sum of the squares.
# (Lesson 188)
def sum_of_squares(numbers, workers)
  jobs = Thread::Queue.new
  numbers.each { jobs << it }
  jobs.close
  lock = Mutex.new
  total = 0
  workers.times.map do
    Thread.new do
      while (n = jobs.pop)
        lock.synchronize { total += n * n }
      end
    end
  end.each(&:join)
  total
end

# 9. Produce a queue that holds at most n items. (Lesson 189)
def bounded_queue(n)
  Thread::SizedQueue.new(n)
end

# 10. Set Thread.current[:user] to the user while the block runs, put back
# what was there before, and produce the block's value. (Lesson 191)
def as_user(user)
  previous = Thread.current[:user]
  Thread.current[:user] = user
  yield
ensure
  Thread.current[:user] = previous
end

# 11. Sum each list in its own Ractor, and produce the sums. (Lesson 192)
def ractor_sums(lists)
  lists.map { |list| Ractor.new(list) { |l| l.sum } }.map(&:value)
end
