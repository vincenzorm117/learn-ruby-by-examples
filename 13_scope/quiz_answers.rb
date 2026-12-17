# Worked answers for quiz 13: Scope
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce the sum of the list by adding each element to a local variable
# from inside an each block. (Lesson 142)
def sum_with_each(list)
  total = 0
  list.each { |n| total += n }
  total
end

# 2. Produce how many words in the list are longer than the limit, counting
# in a variable outside the block. (Lesson 142)
def count_longer(words, limit)
  count = 0
  words.each { |word| count += 1 if word.length > limit }
  count
end

class Ticket
  @issued = 0

  class << self
    # 3. Produce how many tickets have been made. (Lesson 143)
    def issued
      @issued
    end

    # 4. Add one to the count of tickets made. (Lesson 143)
    def issue!
      @issued += 1
    end
  end

  attr_reader :number

  # 5. Count this ticket as issued, and give it the next number: the first
  # ticket is 1, the second 2, and so on. (Lesson 143)
  def initialize
    @number = self.class.issue!
  end
end

class Theme
  class << self
    attr_writer :colour

    # 6. Produce this class's own colour, or "black" if none was set.
    # Subclasses must not share it. (Lesson 144)
    def colour
      @colour || "black"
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
      NAME
    end
  end
end

# 8. Produce the value of the local variable called `name` in the binding.
# (Lesson 146)
def read_variable(scope, name)
  scope.local_variable_get(name)
end

# 9. Produce a lambda that adds one to a private count each time it is
# called, and gives the new count. Each call to make_counter starts again at
# 0. (Lesson 147)
def make_counter
  count = 0
  -> { count += 1 }
end

# 10. Produce a pair of lambdas, [save, load]: save.call(x) remembers x, and
# load.call gives back the last x saved, or nil. (Lesson 147)
def make_box
  value = nil
  save = ->(x) { value = x }
  load = -> { value }
  [save, load]
end
