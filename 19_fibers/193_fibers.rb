# 193: Fibers do nothing until resumed
#
# A Fiber is a block of code that can pause itself and be resumed later.
# Creating one runs nothing. `resume` runs it until it calls `Fiber.yield`,
# which pauses it and hands control back. Unlike threads, fibers never run
# at the same time: you decide exactly when each one runs.
#
# Run: ./run 193

fiber = Fiber.new do
  puts "  fiber: step 1"
  Fiber.yield
  puts "  fiber: step 2"
  Fiber.yield
  puts "  fiber: step 3, finishing"
end

puts "created the fiber; nothing has run yet"
puts "resume:"
fiber.resume
puts "resume:"
fiber.resume
puts "resume:"
fiber.resume
p fiber.alive? # false: it reached the end

# fiber.resume # ERROR FiberError: attempt to resume a terminated fiber

# TRY IT: add a fourth step, and a fourth resume.
