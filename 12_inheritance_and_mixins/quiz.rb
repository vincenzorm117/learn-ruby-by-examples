# Quiz 12: Inheritance and mixins (lessons 125-140)
#
# Replace each `todo` with your own code, then run: ./quiz 12
# Check just one challenge, such as number 3: ./quiz 12 3
# Worked answers: quiz_answers.rb, next to this file

class Shape
  # 1. Produce "a NAME with area AREA", like "a Square with area 4", using
  # the class name and the subclass's own area method. (Lesson 125)
  def describe
    todo
  end

  # 2. Raise NotImplementedError: every subclass must define area. (Lesson
  # 134)
  def area
    todo
  end
end

class Square < Shape
  def initialize(side)
    @side = side
  end

  # 3. Produce the area of the square. (Lesson 125)
  def area
    todo
  end
end

class Cube < Square
  # 4. Produce the surface area of the cube: six times the area of one face,
  # using super. (Lesson 126)
  def area
    todo
  end
end

class Blob < Shape; end

# 5. Produce the list of the class's ancestors up to, but not including,
# Object. (Lesson 127)
def ancestors_below_object(klass)
  todo
end

# 6. Produce the text of everything in the list, by calling to_s on each and
# joining them with spaces. Any object works. (Lesson 128)
def say_all(things)
  todo
end

# 7. Produce the things in the list that have a `call` method. (Lesson 128)
def callables(things)
  todo
end

module Walker
  # 8. Produce "NAME walks". The class provides name. (Lesson 129)
  def walk
    todo
  end
end

module Swimmer
  # 9. Produce "NAME swims". (Lesson 129)
  def swim
    todo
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
    todo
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
    todo
  end
end

module Statistics
  # 12. Produce the average of the numbers in the list this module is added
  # to. (Lesson 132)
  def average
    todo
  end
end

# 13. Add Statistics to just this one list with extend, and produce the list.
# (Lesson 132)
def with_statistics(list)
  todo
end

module Shouting
  # 14. Run the class's own greet with super and produce its result in
  # capitals with "!" added. (Lesson 133)
  def greet
    todo
  end
end

class Host
  prepend Shouting

  def greet = "welcome"
end

Money = Data.define(:cents) do
  # 15. Add two Money values. (Lesson 135)
  def +(other)
    todo
  end

  # 16. Make -money give the negative amount. (Lesson 135)
  def -@
    todo
  end
end

# 17. Produce :integer, :number or :other: :integer for integers, :number for
# any other kind of Numeric, and :other otherwise. Use is_a?. (Lesson 138)
def number_kind(value)
  todo
end

# 18. Give this one object a method `hello` that produces "hi", and produce
# the object. (Lesson 139)
def with_hello(object)
  todo
end

# 19. Produce a new instance of the class you are given. (Lesson 140)
def build(klass)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "Shape#describe" do
  assert_equal "a Square with area 4", Square.new(2).describe
end

check 2, "Shape#area" do
  assert_raises(NotImplementedError) { Blob.new.area }
end

check 3, "Square#area" do
  assert_equal 9, Square.new(3).area
end

check 4, "Cube#area" do
  assert_equal 54, Cube.new(3).area
end

check 5, "ancestors_below_object" do
  assert_equal [Cube, Square, Shape], ancestors_below_object(Cube)
end

check 6, "say_all" do
  assert_equal "1 two three", say_all([1, "two", :three])
end

check 7, "callables" do
  double = ->(x) { x * 2 }
  assert_equal [double], callables([1, double, "x"])
end

check 8, "Walker#walk" do
  assert_equal "Donald walks", Duck.new("Donald").walk
end

check 9, "Swimmer#swim" do
  assert_equal "Donald swims", Duck.new("Donald").swim
end

check 10, "Weight#<=>" do
  light = Weight.new(100)
  heavy = Weight.new(900)
  assert light < heavy, "100 g should be less than 900 g"
  assert_equal [100, 900], [heavy, light].sort.map(&:grams)
end

check 11, "Countdown#each" do
  assert_equal [3, 2, 1], Countdown.new(3).to_a
  assert_equal 6, Countdown.new(3).sum
  assert_equal [2], Countdown.new(3).select(&:even?)
end

check 12, "Statistics#average" do
  list = [1, 2, 3, 4]
  list.extend(Statistics)
  assert_equal 2.5, list.average
end

check 13, "with_statistics" do
  list = with_statistics([2, 4])
  assert_equal 3.0, list.average
  refute [].respond_to?(:average), "other lists should not have average"
end

check 14, "Shouting#greet" do
  assert_equal "WELCOME!", Host.new.greet
end

check 15, "Money#+" do
  assert_equal Money.new(30), Money.new(10) + Money.new(20)
end

check 16, "Money#-@" do
  assert_equal Money.new(-5), -Money.new(5)
end

check 17, "number_kind" do
  assert_equal :integer, number_kind(3)
  assert_equal :number, number_kind(3.5)
  assert_equal :number, number_kind(1/2r)
  assert_equal :other, number_kind("3")
end

check 18, "with_hello" do
  object = with_hello(Object.new)
  assert_equal "hi", object.hello
  refute Object.new.respond_to?(:hello), "only that one object should have hello"
end

check 19, "build" do
  assert_equal [], build(Array)
  assert_equal({}, build(Hash))
end
