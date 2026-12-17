# 198: Calling a method by name
#
# Metaprogramming is code that writes or inspects code while the program
# runs. The simplest piece: `public_send(:name, args)` calls the method whose
# name is in a symbol or string, chosen at run time. `send` does the same,
# but can also call private methods, so prefer public_send.
#
# Run: ./run 198

p 5.public_send(:+, 3)          # 8
p "ruby".public_send("upcase")  # "RUBY"

# Choosing the method from data.
operations = %i[upcase reverse capitalize]
operations.each { |op| puts "#{op}: #{"hello".public_send(op)}" }

class Robot
  def walk = "walking"
  def talk = "talking"

  private

  def self_destruct = "boom"
end

robot = Robot.new
%w[walk talk].each { |command| puts robot.public_send(command) }

p robot.send(:self_destruct) # send ignores private: use with care
# robot.public_send(:self_destruct) # ERROR NoMethodError: private method 'self_destruct' called for an instance of Robot

p robot.respond_to?(:walk), robot.respond_to?(:fly)

# TRY IT: read a command from a list like ["walk", "fly"] and only send it if
# the robot responds to it.
