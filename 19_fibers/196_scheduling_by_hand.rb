# 196: Taking turns: a tiny scheduler
#
# Because a fiber pauses only where it says so, a program can switch between
# many fibers in a loop, giving each a turn. This round-robin loop is the
# heart of every event loop and async library: lots of tasks, one thread,
# each task stepping aside when it has to wait.
#
# Run: ./run 196

def task(name, steps)
  Fiber.new do
    steps.times do |i|
      puts "#{name}: step #{i + 1} of #{steps}"
      Fiber.yield # "I would wait here: let someone else run"
    end
    puts "#{name}: done"
  end
end

tasks = [task("download", 3), task("resize", 1), task("upload", 2)]

until tasks.empty?
  fiber = tasks.shift
  fiber.resume
  tasks.push(fiber) if fiber.alive? # back of the line
end

# TRY IT: give each task a priority, and always resume the highest first.
