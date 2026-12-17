# 203: Hooks: running code when classes change
#
# Ruby calls special methods when certain things happen: `inherited` when a
# class is subclassed, `included` when a module is included, `method_added`
# when a method is defined. Libraries use them to register plugins and set
# things up automatically.
#
# Run: ./run 203

class Plugin
  @registry = []

  class << self
    attr_reader :registry

    def inherited(subclass)
      super
      Plugin.registry << subclass # every subclass registers itself
    end
  end
end

class Markdown < Plugin; end
class Spellcheck < Plugin; end

p Plugin.registry # [Markdown, Spellcheck]

module Trackable
  def self.included(base)
    puts "#{self} was included in #{base}"
    base.extend(ClassMethods) # a common pattern: add class methods too
  end

  module ClassMethods
    def tracked? = true
  end
end

class Order
  include Trackable

  def self.method_added(name) = puts "Order gained a method: #{name}"

  def total = 0
end

p Order.tracked?

# TRY IT: add `def self.extended(base)` to a module and extend an object.
