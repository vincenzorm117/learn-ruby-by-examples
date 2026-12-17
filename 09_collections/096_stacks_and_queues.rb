# 096: Arrays as stacks and queues
#
# An array is also Ruby's stack and queue. For a stack (last in, first out),
# `push` and `pop`. For a queue (first in, first out), `push` and `shift`.
# Both ends are fast, so there is no separate queue class to learn for this.
#
# Run: ./run 96

stack = []
stack.push(1)
stack.push(2)
stack.push(3)
p stack.pop  # 3
p stack.last # 2: look without removing

queue = []
queue.push("first")
queue.push("second")
p queue.shift # "first"
p queue       # ["second"]

# Checking brackets are balanced with a stack.
def balanced?(text)
  pairs = { ")" => "(", "]" => "[" }
  stack = []
  text.each_char do |c|
    if pairs.value?(c)
      stack.push(c)
    elsif pairs.key?(c)
      return false unless stack.pop == pairs[c]
    end
  end
  stack.empty?
end

p balanced?("(a[b])c") # true
p balanced?("(]")      # false

# TRY IT: use a queue to process tasks, where some tasks add new ones.
