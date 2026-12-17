# 194: Passing values in and out of a fiber
#
# `Fiber.yield value` hands a value out, which becomes what `resume` gives
# back. `resume value` hands a value in, which becomes what `Fiber.yield`
# gives back inside the fiber. The first resume's value goes to the block's
# parameter.
#
# Run: ./run 194

running_total = Fiber.new do |first|
  total = first
  loop do
    number = Fiber.yield(total) # hand out the total, wait for a number
    total += number
  end
end

p running_total.resume(10) # 10
p running_total.resume(5)  # 15
p running_total.resume(20) # 35

# A conversation: the fiber asks questions, the caller answers them.
interview = Fiber.new do
  name = Fiber.yield("What is your name?")
  language = Fiber.yield("Hi #{name}! Favourite language?")
  "#{name} likes #{language}"
end

puts interview.resume
puts interview.resume("Ada")
puts interview.resume("Ruby")

# TRY IT: make a fiber that hands out the next even number each time.
