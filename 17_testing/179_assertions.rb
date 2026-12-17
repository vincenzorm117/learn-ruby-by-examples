# 179: Kinds of assertion
#
# Minitest has an assertion for each common check, and each gives a clear
# message when it fails. For every assert_ there is a refute_ that checks
# the opposite. Each test should check one behaviour.
#
# Run: ./run 179

require "minitest/autorun"

class AssertionsTest < Minitest::Test
  def test_truth
    assert [1, 2].any?
    refute [].any?
  end

  def test_equality_and_nil
    assert_equal [1, 2], [2, 1].sort
    assert_nil({}[:missing])
    refute_equal 1, 2
  end

  def test_collections_and_text
    assert_includes %w[a b c], "b"
    assert_empty []
    assert_match(/\d+/, "order 66")
  end

  def test_numbers
    assert_in_delta 0.3, 0.1 + 0.2, 0.0001 # floats: allow a small error
    assert_operator 5, :>, 3
  end

  def test_types
    assert_kind_of Numeric, 5
    assert_instance_of String, "x"
    assert_respond_to "x", :upcase
  end

  def test_with_custom_message
    total = 2 + 2
    assert total == 4, "the total should be 4, but was #{total}"
  end
end

# TRY IT: break test_numbers by changing 0.0001 to 0.0. Then run with
# `ruby 17_testing/179_assertions.rb -v` to see each test's name and time.
