# 152: Taking the block as an object
#
# Writing `&block` as the last parameter turns the block into a Proc object
# you can store, call later, or pass on. Calling another method with `&block`
# turns it back into a block. A bare `&` just passes the block on, without
# naming it.
#
# Run: ./run 152

class Button
  def initialize(label) = @label = label

  def on_click(&handler)
    @handler = handler # keep it for later
    self
  end

  def click = @handler.call(@label)
end

button = Button.new("OK").on_click { |label| puts "#{label} was clicked" }
button.click
button.click

def each_twice(list, &block)
  list.each(&block) # pass the block on
  list.each(&block)
end

each_twice([1, 2]) { |n| print n }
puts

def logged_map(list, &)
  puts "mapping #{list.size} items"
  list.map(&) # an anonymous block, passed on
end

p logged_map([1, 2]) { it + 1 }

# TRY IT: what is the class of the handler? Print @handler.class.
