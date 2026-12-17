# Worked answers for quiz 17: Testing
#
# There is often more than one good answer. If the checks pass, yours is fine.

require "minitest"

# The code under test. Do not change it.
module Slug
  def self.make(text)
    raise ArgumentError, "text is blank" if text.strip.empty?

    text.strip.downcase.gsub(/\s+/, "-")
  end
end

class Cart
  def initialize = @prices = []
  def add(price) = @prices << price
  def total = @prices.sum
end

class SlugTest < Minitest::Test
  # 1. Test that Slug.make turns "Hello" into "hello". (Lesson 178)
  def test_lowercases
    assert_equal "hello", Slug.make("Hello")
  end

  # 2. Test that the spaces between words become single dashes, as in
  # "a b  c" becoming "a-b-c". (Lesson 179)
  def test_spaces_become_dashes
    assert_equal "a-b-c", Slug.make("a b  c")
  end

  # 3. Test that spaces at the ends are removed. (Lesson 179)
  def test_strips_ends
    assert_equal "tea", Slug.make("  tea  ")
  end

  # 4. Test that blank text raises an ArgumentError. (Lesson 180)
  def test_blank_text_raises
    assert_raises(ArgumentError) { Slug.make("   ") }
  end
end

class CartTest < Minitest::Test
  # 5. Make a new Cart in @cart, holding one item of price 5, before each
  # test. (Lesson 181)
  def setup
    @cart = Cart.new
    @cart.add(5)
  end

  def test_total
    @cart.add(10)
    assert_equal 15, @cart.total
  end
end
