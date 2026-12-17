# Quiz 13: Scope (lessons 141-147)
#
# Replace each `todo` with your own code, then run: ./quiz 13
# Check just one challenge, such as number 3: ./quiz 13 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce the sum of the list by adding each element to a local variable
# from inside an each block. (Lesson 142)
def sum_with_each(list)
  todo
end

# 2. Produce how many words in the list are longer than the limit, counting
# in a variable outside the block. (Lesson 142)
def count_longer(words, limit)
  todo
end

class Ticket
  @issued = 0

  class << self
    # 3. Produce how many tickets have been made. (Lesson 143)
    def issued
      todo
    end

    # 4. Add one to the count of tickets made. (Lesson 143)
    def issue!
      todo
    end
  end

  attr_reader :number

  # 5. Count this ticket as issued, and give it the next number: the first
  # ticket is 1, the second 2, and so on. (Lesson 143)
  def initialize
    todo
  end
end

class Theme
  class << self
    attr_writer :colour

    # 6. Produce this class's own colour, or "black" if none was set.
    # Subclasses must not share it. (Lesson 144)
    def colour
      todo
    end
  end
end

class DarkTheme < Theme
  self.colour = "grey"
end

module Settings
  NAME = "settings"

  class Panel
    # 7. Produce NAME from the module around this class, without writing
    # Settings:: in front. (Lesson 145)
    def name
      todo
    end
  end
end

# 8. Produce the value of the local variable called `name` in the binding.
# (Lesson 146)
def read_variable(scope, name)
  todo
end

# 9. Produce a lambda that adds one to a private count each time it is
# called, and gives the new count. Each call to make_counter starts again at
# 0. (Lesson 147)
def make_counter
  todo
end

# 10. Produce a pair of lambdas, [save, load]: save.call(x) remembers x, and
# load.call gives back the last x saved, or nil. (Lesson 147)
def make_box
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "sum_with_each" do
  assert_equal 6, sum_with_each([1, 2, 3])
  assert_equal 0, sum_with_each([])
end

check 2, "count_longer" do
  assert_equal 2, count_longer(%w[a abc abcd ab], 2)
end

check 3, "Ticket.issued" do
  assert_equal Ticket.instance_variable_get(:@issued), Ticket.issued
end

check 4, "Ticket.issue!" do
  before = Ticket.issued
  Ticket.issue!
  assert_equal before + 1, Ticket.issued
end

check 5, "Ticket.new" do
  first = Ticket.new
  second = Ticket.new
  assert_equal first.number + 1, second.number
  assert_equal second.number, Ticket.issued
end

check 6, "Theme.colour" do
  assert_equal "black", Theme.colour
  assert_equal "grey", DarkTheme.colour
end

check 7, "Settings::Panel#name" do
  assert_equal "settings", Settings::Panel.new.name
end

check 8, "read_variable" do
  secret = 42
  assert_equal 42, read_variable(binding, :secret)
  assert_equal 42, secret
end

check 9, "make_counter" do
  a = make_counter
  b = make_counter
  assert_equal 1, a.call
  assert_equal 2, a.call
  assert_equal 1, b.call
end

check 10, "make_box" do
  save, load = make_box
  assert_nil load.call
  save.call(5)
  assert_equal 5, load.call
  save.call("x")
  assert_equal "x", load.call
end
