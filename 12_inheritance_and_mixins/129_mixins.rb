# 129: Sharing methods with modules
#
# A module can hold instance methods, and `include` adds them to any class.
# This is a mixin: a way to share behaviour between classes that are not
# related by inheritance. A class has one superclass, but can include many
# modules.
#
# Run: ./run 129

module Greeter
  def greet = "Hello from #{name}" # uses name, which the class must provide
end

module Describable
  def describe = "#{self.class.name.downcase}: #{name}"
end

class Robot
  include Greeter
  include Describable

  attr_reader :name

  def initialize(name) = @name = name
end

class Town
  include Describable

  attr_reader :name

  def initialize(name) = @name = name
end

r = Robot.new("R2")
puts r.greet
puts r.describe
puts Town.new("Bath").describe

p Robot.ancestors.take(3) # the modules come right after the class
p Robot.include?(Greeter)
p r.is_a?(Greeter)        # true: modules count for is_a?

# TRY IT: what happens if a class includes Greeter but has no name method?
