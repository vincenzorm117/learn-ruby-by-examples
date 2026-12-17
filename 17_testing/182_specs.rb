# 182: Spec style
#
# Minitest also offers a "spec" style, popular with people coming from
# RSpec. `describe` groups tests, `it` defines one, `before` is setup, and
# expectations read like sentences: _(value).must_equal expected. Both styles
# run the same way, so pick the one your project uses.
#
# Run: ./run 182

require "minitest/autorun"

class Stack
  def initialize = @items = []
  def push(item) = @items.push(item) && self
  def pop = @items.pop
  def empty? = @items.empty?
  def size = @items.size
end

describe Stack do
  before do
    @stack = Stack.new
  end

  it "starts empty" do
    _(@stack).must_be :empty?
  end

  it "gives back the last item pushed" do
    @stack.push(1).push(2)
    _(@stack.pop).must_equal 2
    _(@stack.size).must_equal 1
  end

  describe "when empty" do
    it "pops nil" do
      _(@stack.pop).must_be_nil
    end
  end
end

# TRY IT: add a test that pushing three items makes the size 3.
