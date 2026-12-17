# 197: Non-blocking fibers with a scheduler
#
# Ruby can do the switching for you. Install a fiber scheduler, and in
# fibers made with `Fiber.schedule`, calls that wait, such as sleep and
# reading sockets, pause the fiber instead of the whole thread. Gems such as
# async provide full schedulers. This one handles only sleep, which is
# enough to see the idea.
#
# Run: ./run 197

class SleepScheduler
  def initialize = @waiting = {} # fiber => time to wake up

  def fiber(&block) # called by Fiber.schedule
    fiber = Fiber.new(blocking: false, &block)
    fiber.resume
    fiber
  end

  def kernel_sleep(duration = nil) # called by sleep inside a fiber
    @waiting[Fiber.current] = Time.now + (duration || 0)
    Fiber.yield # back to the run loop, until it is time
  end

  def close = run # called when the thread finishes
  def run
    until @waiting.empty?
      fiber, wake_at = @waiting.min_by { |_fiber, time| time }
      delay = wake_at - Time.now
      sleep(delay) if delay.positive? # the real, blocking sleep
      @waiting.delete(fiber)
      fiber.resume
    end
  end

  # Required by the scheduler interface, but not used in this lesson.
  def block(*) = raise(NotImplementedError)
  def unblock(*) = raise(NotImplementedError)
  def io_wait(*) = raise(NotImplementedError)
  def fiber_interrupt(*) = raise(NotImplementedError)
end

started = Time.now
Thread.new do
  Fiber.set_scheduler(SleepScheduler.new)
  %w[a b c].each_with_index do |name, i|
    Fiber.schedule do
      sleep 0.2 * (3 - i)
      puts "#{name} woke up after #{(Time.now - started).round(1)}s"
    end
  end
end.join

puts format("sleeps adding up to 1.2s took %.1fs in all", Time.now - started)

# TRY IT: make each fiber sleep twice, and watch the order of the wake-ups.
