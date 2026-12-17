# Worked answers for quiz 12: Inheritance and mixins
#
# There is often more than one good answer. If the checks pass, yours is fine.

class Shape
  # 1. Produce "a NAME with area AREA", like "a Square with area 4", using
  # the class name and the subclass's own area method. (Lesson 125)
  def describe
    "a #{self.class.name} with area #{area}"
  end

  # 2. Raise NotImplementedError: every subclass must define area. (Lesson
  # 134)
  def area
    raise NotImplementedError, "#{self.class} must define area"
  end
end

class Square < Shape
  def initialize(side)
    @side = side
  end

  # 3. Produce the area of the square. (Lesson 125)
  def area
    @side * @side
  end
end

class Cube < Square
  # 4. Produce the surface area of the cube: six times the area of one face,
  # using super. (Lesson 126)
  def area
    super * 6
  end
end

class Blob < Shape; end

# 5. Produce the list of the class's ancestors up to, but not including,
# Object. (Lesson 127)
def ancestors_below_object(klass)
  klass.ancestors.take_while { |ancestor| ancestor != Object }
end

# 6. Produce the text of everything in the list, by calling to_s on each and
# joining them with spaces. Any object works. (Lesson 128)
def say_all(things)
  things.map(&:to_s).join(" ")
end

# 7. Produce the things in the list that have a `call` method. (Lesson 128)
def callables(things)
  things.select { |thing| thing.respond_to?(:call) }
end

module Walker
  # 8. Produce "NAME walks". The class provides name. (Lesson 129)
  def walk
    "#{name} walks"
  end
end

module Swimmer
  # 9. Produce "NAME swims". (Lesson 129)
  def swim
    "#{name} swims"
  end
end

class Duck
  include Walker
  include Swimmer

  attr_reader :name

  def initialize(name)
    @name = name
  end
end

class Weight
  include Comparable

  attr_reader :grams

  def initialize(grams)
    @grams = grams
  end

  # 10. Compare weights by their grams, so that <, > and sort work. (Lesson
  # 130)
  def <=>(other)
    grams <=> other.grams
  end
end

class Countdown
  include Enumerable

  def initialize(from)
    @from = from
  end

  # 11. Yield the numbers from `from` down to 1, so that Enumerable's methods
  # work. (Lesson 131)
  def each
    @from.downto(1) { |n| yield n }
    self
  end
end

module Statistics
  # 12. Produce the average of the numbers in the list this module is added
  # to. (Lesson 132)
  def average
    sum.fdiv(size)
  end
end

# 13. Add Statistics to just this one list with extend, and produce the list.
# (Lesson 132)
def with_statistics(list)
  list.extend(Statistics)
end

module Shouting
  # 14. Run the class's own greet with super and produce its result in
  # capitals with "!" added. (Lesson 133)
  def greet
    super.upcase + "!"
  end
end

class Host
  prepend Shouting

  def greet = "welcome"
end

Money = Data.define(:cents) do
  # 15. Add two Money values. (Lesson 135)
  def +(other)
    Money.new(cents + other.cents)
  end

  # 16. Make -money give the negative amount. (Lesson 135)
  def -@
    Money.new(-cents)
  end
end

# 17. Produce :integer, :number or :other: :integer for integers, :number for
# any other kind of Numeric, and :other otherwise. Use is_a?. (Lesson 138)
def number_kind(value)
  if value.is_a?(Integer)
    :integer
  elsif value.is_a?(Numeric)
    :number
  else
    :other
  end
end

# 18. Give this one object a method `hello` that produces "hi", and produce
# the object. (Lesson 139)
def with_hello(object)
  def object.hello = "hi"
  object
end

# 19. Produce a new instance of the class you are given. (Lesson 140)
def build(klass)
  klass.new
end
