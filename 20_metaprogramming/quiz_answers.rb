# Worked answers for quiz 20: Metaprogramming
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Call each method named in the list on the object, one after the other,
# each on the result of the one before, and produce the final result. For
# example, chain("  Hi ", [:strip, :upcase]) is "HI". (Lesson 198)
def chain(object, method_names)
  method_names.reduce(object) { |result, name| result.public_send(name) }
end

# 2. Produce the names in the list that the object responds to. (Lesson 198)
def supported(object, method_names)
  method_names.select { object.respond_to?(it) }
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
    SCALES.each do |scale, convert|
      define_method("in_#{scale}") { convert.call(celsius) }
    end
  end
end

class OpenRecord
  def initialize(values)
    @values = values
  end

  # 4. Make record.name give values[:name], for any key in the hash, and
  # raise the usual NoMethodError for other names. (Lesson 200)
  def method_missing(name, *args)
    return super unless @values.key?(name)

    @values[name]
  end

  # 5. Make respond_to? agree with method_missing. (Lesson 200)
  def respond_to_missing?(name, include_private = false)
    @values.key?(name) || super
  end
end

module Flags
  # 6. Write a class macro: `flag :admin` defines admin? (false at first) and
  # admin! (which makes admin? true). The check makes a class that extends
  # Flags and calls flag. (Lesson 201)
  def flag(name)
    define_method("#{name}?") { instance_variable_get("@#{name}") == true }
    define_method("#{name}!") { instance_variable_set("@#{name}", true) }
  end
end

# 7. Produce a hash of the object's instance variables, from name (without
# the @, as a symbol) to value. (Lesson 202)
def ivars(object)
  object.instance_variables.to_h { [it.to_s.delete_prefix("@").to_sym, object.instance_variable_get(it)] }
end

# 8. Produce the names of the required positional parameters of the method,
# like [:a, :b]. (Lesson 202)
def required_params(method)
  method.parameters.filter_map { |kind, name| name if kind == :req }
end

class Shape
  @kinds = []

  class << self
    attr_reader :kinds

    # 9. Add each subclass to Shape.kinds as it is made. (Lesson 203)
    def inherited(subclass)
      super
      Shape.kinds << subclass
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
    settings = new
    settings.instance_eval(&block)
    settings.values
  end

  def set(key, value)
    @values[key] = value
  end
end

# 11. Add a method `double` to the class you are given, which gives back the
# result of calling `*` with 2 on the object. Use class_eval. (Lesson 205)
def add_double(klass)
  klass.class_eval do
    def double = self * 2
  end
end
