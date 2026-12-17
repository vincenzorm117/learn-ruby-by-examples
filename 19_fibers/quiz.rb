# Quiz 19: Fibers (lessons 193-197)
#
# Replace each `todo` with your own code, then run: ./quiz 19
# Check just one challenge, such as number 3: ./quiz 19 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce a fiber that adds "start" to the log, pauses, then adds "end".
# Creating it must not add anything yet. (Lesson 193)
def two_step(log)
  todo
end

# 2. Produce a fiber that hands out the numbers from 1 up, one per resume,
# forever. (Lesson 194)
def counter_fiber
  todo
end

# 3. Produce a fiber that keeps a running maximum: each resume(n) gives back
# the largest number seen so far. (Lesson 194)
def max_tracker
  todo
end

# 4. Run all the fibers in turn, round robin, until all have finished.
# (Lesson 196)
def run_round_robin(fibers)
  todo
end

# 5. Produce the first n values of the enumerator, using next. (Lesson 195)
def first_values(enumerator, n)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "two_step" do
  log = []
  fiber = two_step(log)
  assert_equal [], log
  fiber.resume
  assert_equal ["start"], log
  fiber.resume
  assert_equal ["start", "end"], log
  refute fiber.alive?, "the fiber should have finished"
end

check 2, "counter_fiber" do
  fiber = counter_fiber
  assert_equal [1, 2, 3], Array.new(3) { fiber.resume }
end

check 3, "max_tracker" do
  fiber = max_tracker
  assert_equal 5, fiber.resume(5)
  assert_equal 5, fiber.resume(2)
  assert_equal 9, fiber.resume(9)
  assert_equal 9, fiber.resume(1)
end

check 4, "run_round_robin" do
  log = []
  make = ->(name, steps) { Fiber.new { steps.times { |i| log << "#{name}#{i}"; Fiber.yield } } }
  run_round_robin([make.("a", 2), make.("b", 1), make.("c", 2)])
  assert_equal %w[a0 b0 c0 a1 c1], log
end

check 5, "first_values" do
  assert_equal [1, 2, 3], first_values((1..).each, 3)
  assert_equal %w[x y], first_values(%w[x y z].each, 2)
end
