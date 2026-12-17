# Quiz 17: Testing (lessons 178-182)
#
# Replace each `todo` with your own code, then run: ./quiz 17
# Check just one challenge, such as number 3: ./quiz 17 3
# Worked answers: quiz_answers.rb, next to this file
#
# This time you write the tests. Each check runs your test twice: once
# against the real code, where it must pass, and once against a broken copy
# of the code, where it must fail. A test that never fails catches nothing.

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
    todo
  end

  # 2. Test that the spaces between words become single dashes, as in
  # "a b  c" becoming "a-b-c". (Lesson 179)
  def test_spaces_become_dashes
    todo
  end

  # 3. Test that spaces at the ends are removed. (Lesson 179)
  def test_strips_ends
    todo
  end

  # 4. Test that blank text raises an ArgumentError. (Lesson 180)
  def test_blank_text_raises
    todo
  end
end

class CartTest < Minitest::Test
  # 5. Make a new Cart in @cart, holding one item of price 5, before each
  # test. (Lesson 181)
  def setup
    todo
  end

  def test_total
    @cart.add(10)
    assert_equal 15, @cart.total
  end
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

# Runs one test, and says whether it passed. A todo in it counts as todo.
def passes?(test_class, name)
  result = test_class.new(name).run
  error = result.failures.first
  raise Quiz::Todo if error.respond_to?(:error) && error.error.is_a?(Quiz::Todo)

  result.passed?
end

# Runs the block with Slug.make replaced by a broken version.
def with_broken_slug(broken)
  original = Slug.method(:make)
  Slug.define_singleton_method(:make, &broken)
  yield
ensure
  Slug.define_singleton_method(:make, original)
end

def check_catches(name, broken)
  assert passes?(SlugTest, name), "#{name} should pass against the real Slug.make"
  with_broken_slug(broken) do
    refute passes?(SlugTest, name), "#{name} should fail against a broken Slug.make"
  end
end

check 1, "test_lowercases" do
  check_catches(:test_lowercases, ->(text) { text.strip.gsub(/\s+/, "-") })
end

check 2, "test_spaces_become_dashes" do
  check_catches(:test_spaces_become_dashes, ->(text) { text.strip.downcase.gsub(" ", "-") })
end

check 3, "test_strips_ends" do
  check_catches(:test_strips_ends, ->(text) { text.downcase.gsub(/\s+/, "-") })
end

check 4, "test_blank_text_raises" do
  check_catches(:test_blank_text_raises, ->(text) { text.strip.downcase.gsub(/\s+/, "-") })
end

check 5, "setup" do
  assert passes?(CartTest, :test_total), "test_total should pass with your setup"
end
