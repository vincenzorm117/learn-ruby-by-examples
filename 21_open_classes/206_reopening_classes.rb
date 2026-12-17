# 206: Classes are never closed
#
# Writing `class Name` for a class that already exists does not make a new
# one: it reopens the old one, and anything you define is added to it. This
# lets you split a large class over several files. It also means any code
# can change any class, including Ruby's own.
#
# Run: ./run 206

class Book
  attr_reader :title

  def initialize(title) = @title = title
end

# ...later, perhaps in another file:
class Book
  def shout = title.upcase
end

book = Book.new("Dune")
p book.shout # "DUNE": objects made before reopening get the new method too

# Reopening can replace a method as well. The last definition wins, and
# ruby -w warns "method redefined", since that is often a mistake.
class Book
  def shout = "#{title.upcase}!!!"
end
p book.shout

# TRY IT: reopen Book and give it a to_s method. Then puts book.
