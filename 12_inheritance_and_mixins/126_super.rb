# 126: Calling the parent's version with super
#
# Inside a method, `super` calls the same method in the superclass. Plain
# `super` passes along the same arguments the method got. `super(a, b)`
# passes the ones you choose, and `super()` passes none.
#
# Run: ./run 126

class Employee
  attr_reader :name, :salary

  def initialize(name, salary)
    @name = name
    @salary = salary
  end

  def describe = "#{name}, earning #{salary}"
end

class Manager < Employee
  attr_reader :reports

  def initialize(name, salary, reports)
    super(name, salary) # let Employee set up its part
    @reports = reports
  end

  def describe
    super + ", managing #{reports.size} people" # extend the parent's result
  end
end

boss = Manager.new("Grace", 9000, %w[ada tim])
puts boss.describe

# TRY IT: change super(name, salary) to plain super. What error do you get,
# and why?
