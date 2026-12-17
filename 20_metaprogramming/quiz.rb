# Quiz 20: Metaprogramming (lessons 198-205)
#
# Replace each `todo` with your own code, then run: ./quiz 20
# Check just one challenge, such as number 3: ./quiz 20 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Call each method named in the list on the object, one after the other,
# each on the result of the one before, and produce the final result. For
# example, chain("  Hi ", [:strip, :upcase]) is "HI". (Lesson 198)
def chain(object, method_names)
  todo
end

# 2. Produce the names in the list that the object responds to. (Lesson 198)
def supported(object, method_names)
  todo
end

class Temperature
  attr_reader :celsius

  def initialize(celsius)
    @celsius = celsius
  end

  SCALES = { fahrenheit: ->(c) { c * 9 / 5.0 + 32 }, kelvin: ->(c) { c + 273.15 } }.freeze

  # 3. Define a method for each entry of SCALES, named "in_" and the scale
  # (in_fahrenheit, in_kelvin), that converts celsius with the lambda. The
  # check calls define_conversions once, before using them. (Lesson 199)
  def self.define_conversions
    todo
  end
end

class OpenRecord
  def initialize(values)
    @values = values
  end

  # 4. Make record.name give values[:name], for any key in the hash, and
  # raise the usual NoMethodError for other names. (Lesson 200)
  def method_missing(name, *args)
    todo
  end

  # 5. Make respond_to? agree with method_missing. (Lesson 200)
  def respond_to_missing?(name, include_private = false)
    todo
  end
end

module Flags
  # 6. Write a class macro: `flag :admin` defines admin? (false at first) and
  # admin! (which makes admin? true). The check makes a class that extends
  # Flags and calls flag. (Lesson 201)
  def flag(name)
    todo
  end
end

# 7. Produce a hash of the object's instance variables, from name (without
# the @, as a symbol) to value. (Lesson 202)
def ivars(object)
  todo
end

# 8. Produce the names of the required positional parameters of the method,
# like [:a, :b]. (Lesson 202)
def required_params(method)
  todo
end

class Shape
  @kinds = []

  class << self
    attr_reader :kinds

    # 9. Add each subclass to Shape.kinds as it is made. (Lesson 203)
    def inherited(subclass)
      todo
    end
  end
end

class Settings
  attr_reader :values

  def initialize
    @values = {}
  end

  # 10. Run the block with self set to a new Settings, where `set :key,
  # value` records each setting, and produce the values hash. (Lesson 204)
  def self.configure(&block)
    todo
  end

  def set(key, value)
    @values[key] = value
  end
end

# 11. Add a method `double` to the class you are given, which gives back the
# result of calling `*` with 2 on the object. Use class_eval. (Lesson 205)
def add_double(klass)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "chain" do
  assert_equal "HI", chain("  Hi ", [:strip, :upcase])
  assert_equal 5, chain(5, [])
end

check 2, "supported" do
  assert_equal [:upcase], supported("x", [:upcase, :fly])
end

check 3, "Temperature.define_conversions" do
  Temperature.define_conversions
  assert_in_delta 212.0, Temperature.new(100).in_fahrenheit
  assert_in_delta 273.15, Temperature.new(0).in_kelvin
end

check 4, "OpenRecord#method_missing" do
  record = OpenRecord.new(name: "Ada", age: 36)
  assert_equal "Ada", record.name
  assert_equal 36, record.age
  assert_raises(NoMethodError) { record.colour }
end

check 5, "OpenRecord#respond_to_missing?" do
  record = OpenRecord.new(name: "Ada")
  assert_equal true, record.respond_to?(:name)
  assert_equal false, record.respond_to?(:colour)
end

check 6, "Flags#flag" do
  account_class = Class.new do
    extend Flags

    flag :admin
    flag :verified
  end
  account = account_class.new
  assert_equal false, account.admin?
  account.admin!
  assert_equal true, account.admin?
  assert_equal false, account.verified?
end

check 7, "ivars" do
  object = Object.new
  object.instance_variable_set(:@a, 1)
  object.instance_variable_set(:@b, "two")
  assert_equal({ a: 1, b: "two" }, ivars(object))
end

check 8, "required_params" do
  example = ->(a, b, c = 1, *rest, key:) {}
  assert_equal [:a, :b], required_params(example)
  assert_equal [], required_params(-> {})
end

check 9, "Shape.inherited" do
  circle = Class.new(Shape)
  square = Class.new(Shape)
  assert_equal [circle, square], Shape.kinds.last(2)
end

check 10, "Settings.configure" do
  values = Settings.configure do
    set :theme, "dark"
    set :size, 14
  end
  assert_equal({ theme: "dark", size: 14 }, values)
end

check 11, "add_double" do
  klass = Class.new(String)
  add_double(klass)
  assert_equal "abab", klass.new("ab").double
  refute "ab".respond_to?(:double), "only the class you were given should change"
end
