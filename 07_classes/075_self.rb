# 075: self
#
# Inside a method, `self` is the object the method was called on. Calling a
# method with no object in front calls it on self. A setter is the exception:
# `age = 5` would make a local variable, so write `self.age = 5`.
#
# Run: ./run 75

class Counter
  attr_accessor :count

  def initialize
    @count = 0
  end

  def increment
    self.count += 1 # without self., this would be a local variable
    self            # giving back self lets calls be chained
  end

  def report
    "count is #{count}" # count with no object in front means self.count
  end
end

c = Counter.new
c.increment.increment.increment
puts c.report

# At the top level of a file, self is an object called main.
p self

# TRY IT: remove `self.` from `self.count += 1`, and see what goes wrong.
