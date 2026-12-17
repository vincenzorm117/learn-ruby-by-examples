# 199: Defining methods while the program runs
#
# `define_method(name) { |args| ... }` defines a method from a block. Since
# the name can come from data, a loop can write a family of similar methods.
# The block is a closure, so it can use variables from around it.
#
# Run: ./run 199

class Light
  STATES = %i[off dim bright].freeze

  attr_reader :state

  def initialize = @state = :off

  STATES.each do |name|
    define_method("#{name}!") { @state = name }   # off!, dim!, bright!
    define_method("#{name}?") { @state == name }  # off?, dim?, bright?
  end
end

light = Light.new
p light.off?    # true
light.bright!
p light.bright? # true
p light.state

p Light.instance_methods(false).sort

# TRY IT: add :blinking to STATES. Which new methods appear?
