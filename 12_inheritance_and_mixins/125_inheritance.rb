# 125: Inheritance
#
# `class Dog < Animal` makes Dog a subclass of Animal: a Dog has every method
# an Animal has, and can add its own or replace them. A class has exactly one
# superclass. Classes with no `<` inherit from Object.
#
# Run: ./run 125

class Animal
  attr_reader :name

  def initialize(name)
    @name = name
  end

  def speak = "..."
  def introduce = "#{name} says #{speak}"
end

class Dog < Animal
  def speak = "Woof" # replaces Animal#speak
  def fetch = "#{name} fetches the ball"
end

class Cat < Animal
  def speak = "Meow"
end

[Dog.new("Rex"), Cat.new("Tom"), Animal.new("Generic")].each do |animal|
  puts animal.introduce # introduce calls the subclass's own speak
end

puts Dog.new("Rex").fetch
p Dog.superclass, Animal.superclass
p Dog.new("Rex").is_a?(Animal) # true

# Cat.new("Tom").fetch # ERROR NoMethodError: undefined method 'fetch' for an instance of Cat

# TRY IT: add a Puppy class that inherits from Dog.
