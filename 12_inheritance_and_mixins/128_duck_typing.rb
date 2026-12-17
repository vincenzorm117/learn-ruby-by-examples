# 128: Duck typing
#
# "If it walks like a duck and quacks like a duck, it is a duck." Ruby code
# usually cares about what an object can do, not about its class. Any object
# with the right methods works, with no shared parent or interface needed.
#
# Run: ./run 128

class Duck
  def speak = "Quack"
end

class Robot
  def speak = "Beep boop"
end

class Person
  def initialize(name) = @name = name
  def speak = "Hello, I am #{@name}"
end

[Duck.new, Robot.new, Person.new("Ada")].each { |thing| puts thing.speak }

# Ruby's own methods do this too: << works on anything that has a << method.
def log_to(target)
  target << "line one\n"
  target << "line two\n"
end

log_to($stdout)        # an IO
lines = []
log_to(lines)          # an Array
p lines
log_to(text = +"")     # a String
p text

# respond_to? asks before calling, when you must.
p 5.respond_to?(:speak)

# TRY IT: pass a Set to log_to. Does it work? What does it hold afterwards?
