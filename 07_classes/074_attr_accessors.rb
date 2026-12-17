# 074: Reading and writing attributes
#
# Instance variables are private to the object. To let other code read one,
# write a method with the same name. `attr_reader` writes that method for you,
# `attr_writer` writes a setter (`name=`), and `attr_accessor` writes both.
#
# Run: ./run 74

class Person
  attr_reader :name       # def name = @name
  attr_accessor :age      # def age = @age, and def age=(value) ...

  def initialize(name, age)
    @name = name
    @age = age
  end
end

ada = Person.new("Ada", 36)
puts ada.name
ada.age = 37      # calls the method age=
ada.age += 1      # age=(age + 1)
puts ada.age

# ada.name = "Grace" # ERROR NoMethodError: undefined method 'name=' for an instance of Person

# A setter written by hand can check the value.
class Thermostat
  attr_reader :target

  def target=(value)
    @target = value.clamp(10, 30)
  end
end

t = Thermostat.new
t.target = 50
p t.target # 30

# TRY IT: change attr_reader :name to attr_accessor :name, and uncomment the
# ERROR line.
