# 132: extend: adding a module's methods to one object
#
# `include` adds a module's methods to every instance of a class. `extend`
# adds them to just one object. Extending a class adds them to the class
# itself, as class methods.
#
# Run: ./run 132

module Loud
  def shout = to_s.upcase + "!"
end

greeting = +"hello" # + because extend changes the object: lesson 054
greeting.extend(Loud)
puts greeting.shout

# "bye".shout # ERROR NoMethodError: undefined method 'shout' for an instance of String

module Countable
  def instances = @instances ||= 0
  def track! = @instances = instances + 1
end

class Widget
  extend Countable # class methods

  def initialize = self.class.track!
end

3.times { Widget.new }
p Widget.instances # 3

# TRY IT: extend a single Array with a module that adds an `average` method.
