# Quiz 18: Concurrency (lessons 183-192)
#
# Replace each `todo` with your own code, then run: ./quiz 18
# Check just one challenge, such as number 3: ./quiz 18 3
# Worked answers: quiz_answers.rb, next to this file

Warning[:experimental] = false # given: hides the Ractor warning

# 1. Start one thread per element that runs the block on it, and produce the
# results in the same order as the list. (Lesson 184)
def parallel_map(list, &block)
  todo
end

# 2. Produce true if the thread finishes within the given number of seconds,
# and false if it is still running. Hint: join takes a time limit. (Lesson
# 183)
def finishes_within?(thread, seconds)
  todo
end

# 3. Produce the thread's value, or "failed: MESSAGE" if the thread raised.
# (Lesson 184)
def value_or_failure(thread)
  todo
end

class SafeCounter
  # 4. Start at 0, with a Mutex to protect the count. (Lesson 187)
  def initialize
    todo
  end

  # 5. Add one to the count, safely even when many threads call it at once.
  # (Lesson 187)
  def increment
    todo
  end

  # 6. Produce the count. (Lesson 187)
  def value
    todo
  end
end

# 7. Take items from the queue until it is closed and empty, and produce
# them as a list. (Lesson 188)
def drain(queue)
  todo
end

# 8. Square the numbers using the given number of worker threads that take
# numbers from a shared Thread::Queue. Produce the sum of the squares.
# (Lesson 188)
def sum_of_squares(numbers, workers)
  todo
end

# 9. Produce a queue that holds at most n items. (Lesson 189)
def bounded_queue(n)
  todo
end

# 10. Set Thread.current[:user] to the user while the block runs, put back
# what was there before, and produce the block's value. (Lesson 191)
def as_user(user)
  todo
end

# 11. Sum each list in its own Ractor, and produce the sums. (Lesson 192)
def ractor_sums(lists)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "parallel_map" do
  started = Time.now
  result = parallel_map([3, 1, 2]) { |n| sleep 0.1; n * 10 }
  assert_equal [30, 10, 20], result
  assert Time.now - started < 0.25, "the blocks should run at the same time"
end

check 2, "finishes_within?" do
  assert_equal true, finishes_within?(Thread.new { 1 + 1 }, 1)
  slow = Thread.new { sleep 1 }
  assert_equal false, finishes_within?(slow, 0.05)
  slow.kill
end

check 3, "value_or_failure" do
  assert_equal 2, value_or_failure(Thread.new { 1 + 1 })
  failing = Thread.new { raise "boom" }
  failing.report_on_exception = false
  assert_equal "failed: boom", value_or_failure(failing)
end

check 4, "SafeCounter.new" do
  counter = SafeCounter.new
  assert_equal 0, counter.instance_variable_get(:@count)
  assert_equal Mutex, counter.instance_variable_get(:@lock).class
end

check 5, "SafeCounter#increment" do
  counter = SafeCounter.new
  counter.increment
  assert_equal 1, counter.instance_variable_get(:@count)
end

check 6, "SafeCounter#value" do
  counter = SafeCounter.new
  10.times.map { Thread.new { 100.times { counter.increment } } }.each(&:join)
  assert_equal 1000, counter.value
end

check 7, "drain" do
  queue = Thread::Queue.new
  Thread.new { 3.times { |i| queue << i; sleep 0.01 }; queue.close }
  assert_equal [0, 1, 2], drain(queue)
end

check 8, "sum_of_squares" do
  assert_equal 385, sum_of_squares((1..10).to_a, 3)
  assert_equal 0, sum_of_squares([], 2)
end

check 9, "bounded_queue" do
  queue = bounded_queue(2)
  assert_equal Thread::SizedQueue, queue.class
  assert_equal 2, queue.max
end

check 10, "as_user" do
  Thread.current[:user] = "guest"
  assert_equal "ada!", as_user("ada") { "#{Thread.current[:user]}!" }
  assert_equal "guest", Thread.current[:user]
  assert_raises(RuntimeError) { as_user("bob") { raise "x" } }
  assert_equal "guest", Thread.current[:user]
  Thread.current[:user] = nil
end

check 11, "ractor_sums" do
  assert_equal [6, 15], ractor_sums([[1, 2, 3], [4, 5, 6]])
end
