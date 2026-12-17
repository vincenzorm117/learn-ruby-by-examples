# 144: Class variables, and why to avoid them
#
# A name with two @ signs, @@name, is a class variable. It is shared by the
# class, all its instances, and all its subclasses: they all see one single
# variable. That sharing with subclasses is rarely what you want, so most
# code uses an instance variable on the class instead (lesson 143).
#
# Run: ./run 144

class Animal
  @@sound = "..."

  def self.sound = @@sound
  def self.sound=(value)
    @@sound = value
  end
end

class Dog < Animal
  self.sound = "woof" # oops: this changes Animal's @@sound too
end

class Cat < Animal; end

p Animal.sound # "woof"
p Cat.sound    # "woof"

# With class-level instance variables, each class has its own.
class Plant
  class << self
    attr_writer :colour

    def colour = @colour || "green"
  end
end

class Rose < Plant
  self.colour = "red"
end

p Plant.colour # "green"
p Rose.colour  # "red"

# TRY IT: add a Cow < Animal with sound "moo". What does Dog.sound give now?
