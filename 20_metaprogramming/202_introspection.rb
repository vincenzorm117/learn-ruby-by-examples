# 202: Looking inside objects
#
# Ruby can tell you a lot about any object while the program runs: its
# methods, its instance variables, where a method was defined, and how many
# parameters it takes. `instance_variable_get` and `_set` reach inside, which
# tools and debuggers need, but normal code should not.
#
# Run: ./run 202

class Point
  def initialize(x, y)
    @x = x
    @y = y
  end

  def distance_to(other, metric: :euclid) = [other, metric]
end

point = Point.new(1, 2)

p point.instance_variables                 # [:@x, :@y]
p point.instance_variable_get(:@x)         # 1
point.instance_variable_set(:@x, 10)
p point.instance_variable_get(:@x)         # 10

p Point.instance_methods(false)            # [:distance_to]
m = Point.instance_method(:distance_to)
p m.parameters                             # [[:req, :other], [:key, :metric]]
p m.arity
p m.source_location                        # [file, line]

p Point.public_method_defined?(:distance_to)
p point.methods.include?(:distance_to)

# TRY IT: print 5.method(:+).parameters and String.instance_method(:center).arity.
