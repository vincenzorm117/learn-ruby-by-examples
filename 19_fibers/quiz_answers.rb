# Worked answers for quiz 19: Fibers
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce a fiber that adds "start" to the log, pauses, then adds "end".
# Creating it must not add anything yet. (Lesson 193)
def two_step(log)
  Fiber.new do
    log << "start"
    Fiber.yield
    log << "end"
  end
end

# 2. Produce a fiber that hands out the numbers from 1 up, one per resume,
# forever. (Lesson 194)
def counter_fiber
  Fiber.new do
    n = 0
    loop { Fiber.yield(n += 1) }
  end
end

# 3. Produce a fiber that keeps a running maximum: each resume(n) gives back
# the largest number seen so far. (Lesson 194)
def max_tracker
  Fiber.new do |first|
    best = first
    loop do
      n = Fiber.yield(best)
      best = n if n > best
    end
  end
end

# 4. Run all the fibers in turn, round robin, until all have finished.
# (Lesson 196)
def run_round_robin(fibers)
  queue = fibers.dup
  until queue.empty?
    fiber = queue.shift
    fiber.resume
    queue << fiber if fiber.alive?
  end
end

# 5. Produce the first n values of the enumerator, using next. (Lesson 195)
def first_values(enumerator, n)
  Array.new(n) { enumerator.next }
end
