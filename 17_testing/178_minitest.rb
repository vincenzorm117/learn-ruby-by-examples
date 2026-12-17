# 178: Writing a test
#
# Ruby comes with Minitest, a small testing library. A test is a method whose
# name starts with test_, in a class that inherits from Minitest::Test.
# Requiring "minitest/autorun" runs every test when the file finishes
# loading, in a random order, and prints a dot for each one that passes.
#
# Run: ./run 178

require "minitest/autorun"

def add(a, b) = a + b

class AddTest < Minitest::Test
  def test_adds_two_numbers
    assert_equal 5, add(2, 3) # expected value first, then the actual one
  end

  def test_adds_negative_numbers
    assert_equal(-1, add(2, -3))
  end

  def test_adds_strings_too
    assert_equal "ab", add("a", "b")
  end
end

# TRY IT: change 5 to 6 and run again. Read how a failure is reported.
