# 195: Fibers behind enumerators
#
# The external enumerators from lesson 169 are fibers. Each call to `next`
# resumes a fiber that runs the each loop until it yields one more element.
# Here is a tiny version, built with a Fiber directly.
#
# Run: ./run 195

class Generator
  def initialize(&producer)
    @fiber = Fiber.new do
      producer.call(->(value) { Fiber.yield(value) })
      raise StopIteration
    end
  end

  def next = @fiber.resume
end

countdown = Generator.new do |emit|
  3.downto(1) { emit.call(it) }
  emit.call("liftoff")
end

p countdown.next # 3
p countdown.next # 2
p countdown.next # 1
p countdown.next # "liftoff"
begin
  countdown.next
rescue StopIteration
  puts "no more"
end

# The built-in version, which works the same way.
enum = Enumerator.new { |y| 3.downto(1) { y << it } }
p enum.next, enum.next

# TRY IT: make a Generator for the squares of 1 to 5.
