# 143: Where instance variables live
#
# An instance variable belongs to whatever `self` is when it runs. Inside an
# instance method, that is the object. Inside the class body, self is the
# class, so @count there belongs to the class, not to its objects. An
# instance variable that was never set reads as nil.
#
# Run: ./run 143

class Visitor
  @count = 0 # belongs to the class Visitor itself

  class << self
    attr_reader :count

    def arrive = @count += 1
  end

  def initialize(name)
    @name = name # belongs to this one visitor
    self.class.arrive
  end

  def name = @name
  def nickname = @nickname # never set
end

a = Visitor.new("Ada")
Visitor.new("Tim")

p Visitor.count   # 2
p a.name          # "Ada"
p a.nickname      # nil
p a.instance_variables # [:@name]
p Visitor.instance_variables # [:@count]

# TRY IT: add a method `count` to Visitor that returns @count. What does
# a.count give, and why?
