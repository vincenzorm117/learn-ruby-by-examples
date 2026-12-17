# Quiz 7: Classes (lessons 073-081)
#
# Replace each `todo` with your own code, then run: ./quiz 7
# Check just one challenge, such as number 3: ./quiz 7 3
# Worked answers: quiz_answers.rb, next to this file
#
# Here the challenges are methods inside classes. Fill in each method marked
# with its challenge number. You may add attr_reader lines and other methods
# of your own as well.

class Rectangle
  # 1. Store the width and height in instance variables. (Lesson 073)
  def initialize(width, height)
    todo
  end

  # 2. Produce the area. (Lesson 073)
  def area
    todo
  end

  # 3. Produce true if the width and height are equal. (Lesson 073)
  def square?
    todo
  end

  # 4. Produce the width, so that rect.width works from outside. (Lesson 074)
  def width
    todo
  end

  # 5. Make the rectangle twice as wide and twice as high, changing it.
  # (Lesson 073)
  def double!
    todo
  end
end

class Book
  attr_reader :title

  # 6. Store the title, and start with 0 pages read. (Lesson 073)
  def initialize(title)
    todo
  end

  # 7. Produce the number of pages read. (Lesson 074)
  def pages_read
    todo
  end

  # 8. Let code outside set the pages read, as book.pages_read = 50, but
  # never below 0. (Lesson 074)
  def pages_read=(pages)
    todo
  end

  # 9. Add the pages to the pages read and give back the book itself, so
  # that calls can be chained: book.read(10).read(5). (Lesson 075)
  def read(pages)
    todo
  end

  # 10. Produce a book with the title in capitals. (Lesson 076)
  def self.shouting(title)
    todo
  end

  # 11. Make puts show the book as: "Dune" (12 pages read). (Lesson 077)
  def to_s
    todo
  end
end

class Version
  attr_reader :major, :minor

  def initialize(major, minor)
    @major = major
    @minor = minor
  end

  # 12. Two versions are == when their major and minor numbers are equal.
  # (Lesson 078)
  def ==(other)
    todo
  end

  # 13. Make equal versions count as the same hash key: define eql? as ==, and
  # hash from the two numbers. (Lesson 078)
  def eql?(other)
    todo
  end

  def hash
    todo
  end

  # 14. Produce true if this version is newer than the other. (Lesson 079)
  def newer_than?(other)
    todo
  end

  protected

  # 15. Produce a single number for comparing: major * 1000 + minor. Other
  # versions can call this, but code outside cannot. (Lesson 079)
  def as_number
    todo
  end
end

Card = Struct.new(:rank, :suit) do
  # 16. Produce text like "Q of hearts". (Lesson 080)
  def to_s
    todo
  end
end

# 17. Produce a Card for the ace of spades, with rank "A" and suit "spades".
# (Lesson 080)
def ace_of_spades
  todo
end

Money = Data.define(:amount, :currency) do
  # 18. Produce a new Money with the amounts added. (Lesson 081)
  def +(other)
    todo
  end

  # 19. Produce a copy of the money with the amount multiplied. (Lesson 081)
  def times(n)
    todo
  end
end

# 20. Produce a Money of 0 in the given currency. (Lesson 081)
def zero_money(currency)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "Rectangle.new" do
  rect = Rectangle.new(3, 4)
  assert_equal 3, rect.instance_variable_get(:@width)
  assert_equal 4, rect.instance_variable_get(:@height)
end

check 2, "Rectangle#area" do
  assert_equal 12, Rectangle.new(3, 4).area
end

check 3, "Rectangle#square?" do
  assert_equal true, Rectangle.new(2, 2).square?
  assert_equal false, Rectangle.new(2, 3).square?
end

check 4, "Rectangle#width" do
  assert_equal 3, Rectangle.new(3, 4).width
end

check 5, "Rectangle#double!" do
  rect = Rectangle.new(3, 4)
  rect.double!
  assert_equal 48, rect.area
end

check 6, "Book.new" do
  book = Book.new("Dune")
  assert_equal "Dune", book.title
  assert_equal 0, book.instance_variable_get(:@pages_read)
end

check 7, "Book#pages_read" do
  assert_equal 0, Book.new("Dune").pages_read
end

check 8, "Book#pages_read=" do
  book = Book.new("Dune")
  book.pages_read = 50
  assert_equal 50, book.pages_read
  book.pages_read = -5
  assert_equal 0, book.pages_read
end

check 9, "Book#read" do
  book = Book.new("Dune")
  assert book.read(10).equal?(book), "read should give back the book itself"
  book.read(5).read(2)
  assert_equal 17, book.pages_read
end

check 10, "Book.shouting" do
  book = Book.shouting("dune")
  assert_equal Book, book.class
  assert_equal "DUNE", book.title
end

check 11, "Book#to_s" do
  book = Book.new("Dune")
  book.read(12)
  assert_equal "\"Dune\" (12 pages read)", "#{book}"
end

check 12, "Version#==" do
  assert_equal true, Version.new(1, 2) == Version.new(1, 2)
  assert_equal false, Version.new(1, 2) == Version.new(1, 3)
  assert_equal false, Version.new(1, 2) == "1.2"
end

check 13, "Version#eql? and #hash" do
  table = { Version.new(1, 2) => "stable" }
  assert_equal "stable", table[Version.new(1, 2)]
  assert_equal 1, [Version.new(3, 0), Version.new(3, 0)].uniq.size
end

check 14, "Version#newer_than?" do
  assert_equal true, Version.new(2, 0).newer_than?(Version.new(1, 9))
  assert_equal false, Version.new(1, 2).newer_than?(Version.new(1, 10))
end

check 15, "Version#as_number" do
  assert_raises(NoMethodError) { Version.new(1, 2).as_number }
  assert_equal 1002, Version.new(1, 2).send(:as_number)
end

check 16, "Card#to_s" do
  assert_equal "Q of hearts", Card.new("Q", "hearts").to_s
end

check 17, "ace_of_spades" do
  assert_equal Card.new("A", "spades"), ace_of_spades
end

check 18, "Money#+" do
  sum = Money.new(5, "EUR") + Money.new(7, "EUR")
  assert_equal Money.new(12, "EUR"), sum
end

check 19, "Money#times" do
  assert_equal Money.new(15, "USD"), Money.new(5, "USD").times(3)
end

check 20, "zero_money" do
  assert_equal Money.new(0, "GBP"), zero_money("GBP")
end
