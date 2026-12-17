# 107: A queue where the largest comes out first
#
# A priority queue hands out its most important element first. Ruby has no
# built-in one. For small queues, keep the array sorted (lesson 106) and pop
# from the end. This lesson wraps that in a tiny class.
#
# Run: ./run 107

class PriorityQueue
  def initialize
    @items = [] # kept sorted, smallest priority first
  end

  def push(priority, item)
    index = @items.bsearch_index { |(other, _)| other > priority } || @items.size
    @items.insert(index, [priority, item])
    self
  end

  def pop = @items.pop&.last
  def empty? = @items.empty?
  def size = @items.size
end

tasks = PriorityQueue.new
tasks.push(2, "write report")
tasks.push(5, "fix the outage")
tasks.push(1, "water the plants")
tasks.push(5, "call the boss")

puts tasks.pop until tasks.empty? # equal priorities: the newest comes first

# TRY IT: make pop give the smallest priority instead.
