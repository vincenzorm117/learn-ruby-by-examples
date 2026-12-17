# Worked answers for quiz 7: Classes
#
# There is often more than one good answer. If the checks pass, yours is fine.

class Rectangle
  # 1. Store the width and height in instance variables. (Lesson 073)
  def initialize(width, height)
    @width = width
    @height = height
  end

  # 2. Produce the area. (Lesson 073)
  def area
    @width * @height
  end

  # 3. Produce true if the width and height are equal. (Lesson 073)
  def square?
    @width == @height
  end

  # 4. Produce the width, so that rect.width works from outside. (Lesson 074)
  def width
    @width
  end

  # 5. Make the rectangle twice as wide and twice as high, changing it.
  # (Lesson 073)
  def double!
    @width *= 2
    @height *= 2
  end
end

class Book
  attr_reader :title

  # 6. Store the title, and start with 0 pages read. (Lesson 073)
  def initialize(title)
    @title = title
    @pages_read = 0
  end

  # 7. Produce the number of pages read. (Lesson 074)
  def pages_read
    @pages_read
  end

  # 8. Let code outside set the pages read, as book.pages_read = 50, but
  # never below 0. (Lesson 074)
  def pages_read=(pages)
    @pages_read = [pages, 0].max
  end

  # 9. Add the pages to the pages read and give back the book itself, so
  # that calls can be chained: book.read(10).read(5). (Lesson 075)
  def read(pages)
    @pages_read += pages
    self
  end

  # 10. Produce a book with the title in capitals. (Lesson 076)
  def self.shouting(title)
    new(title.upcase)
  end

  # 11. Make puts show the book as: "Dune" (12 pages read). (Lesson 077)
  def to_s
    "\"#{title}\" (#{pages_read} pages read)"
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
    other.is_a?(Version) && major == other.major && minor == other.minor
  end

  # 13. Make equal versions count as the same hash key: define eql? as ==, and
  # hash from the two numbers. (Lesson 078)
  def eql?(other)
    self == other
  end

  def hash
    [major, minor].hash
  end

  # 14. Produce true if this version is newer than the other. (Lesson 079)
  def newer_than?(other)
    as_number > other.as_number
  end

  protected

  # 15. Produce a single number for comparing: major * 1000 + minor. Other
  # versions can call this, but code outside cannot. (Lesson 079)
  def as_number
    major * 1000 + minor
  end
end

Card = Struct.new(:rank, :suit) do
  # 16. Produce text like "Q of hearts". (Lesson 080)
  def to_s
    "#{rank} of #{suit}"
  end
end

# 17. Produce a Card for the ace of spades, with rank "A" and suit "spades".
# (Lesson 080)
def ace_of_spades
  Card.new("A", "spades")
end

Money = Data.define(:amount, :currency) do
  # 18. Produce a new Money with the amounts added. (Lesson 081)
  def +(other)
    with(amount: amount + other.amount)
  end

  # 19. Produce a copy of the money with the amount multiplied. (Lesson 081)
  def times(n)
    with(amount: amount * n)
  end
end

# 20. Produce a Money of 0 in the given currency. (Lesson 081)
def zero_money(currency)
  Money.new(amount: 0, currency:)
end
