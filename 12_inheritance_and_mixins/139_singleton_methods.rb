# 139: Methods on a single object
#
# `def object.name` adds a method to one object only. It lives in that
# object's own hidden class, its singleton class. Class methods are exactly
# this: methods on the one object that is the class.
#
# Run: ./run 139

robot = Object.new

def robot.speak = "beep"

p robot.speak
p robot.singleton_methods # [:speak]

# Object.new.speak # ERROR NoMethodError: undefined method 'speak' for an instance of Object

class Config
  def self.load = "loading" # def self.x is def Config.x
end

p Config.singleton_methods # [:load]

# class << self opens the singleton class, to define several at once.
class Config
  class << self
    def defaults = { debug: false }
    attr_accessor :current
  end
end

Config.current = :production
p Config.current, Config.defaults

# TRY IT: give one string a method `shout`. Does another string have it?
