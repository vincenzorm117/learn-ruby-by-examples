# 127: How Ruby finds a method
#
# When you call a method, Ruby looks in the object's class, then its
# modules, then the superclass, and so on up to BasicObject. `ancestors`
# lists that order. The first match wins. If nothing matches, you get a
# NoMethodError.
#
# Run: ./run 127

class Vehicle
  def wheels = 4
  def describe = "#{self.class.name} with #{wheels} wheels"
end

class Motorbike < Vehicle
  def wheels = 2
end

p Motorbike.ancestors # [Motorbike, Vehicle, Object, Kernel, BasicObject]
puts Motorbike.new.describe

# Where does a method come from?
p Motorbike.instance_method(:describe).owner # Vehicle
p Motorbike.instance_method(:wheels).owner   # Motorbike
p Motorbike.instance_method(:puts).owner     # Kernel: where puts lives

p Motorbike.method_defined?(:wheels) # true

# TRY IT: print String.ancestors and Integer.ancestors.
