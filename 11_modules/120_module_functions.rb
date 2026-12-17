# 120: Modules of helper methods
#
# A module can hold methods to call on the module itself, like Math.sqrt.
# Define them with `def self.name`, or put `module_function` above ordinary
# defs. Modules cannot be instantiated: there is no Shop.new.
#
# Run: ./run 120

module Geometry
  def self.circle_area(r) = Math::PI * r * r
end

module Text
  module_function

  def shout(text) = text.upcase + "!"
  def whisper(text) = text.downcase + "..."
end

p Geometry.circle_area(2).round(2)
p Text.shout("hi")
p Text.whisper("HELLO")

# Math is such a module.
p Math.sqrt(2)

# Geometry.new # ERROR NoMethodError: undefined method 'new' for module Geometry

# TRY IT: add Text.title, which capitalises every word.
