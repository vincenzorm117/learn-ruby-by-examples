# 192: Ractors: running Ruby in parallel
#
# A Ractor is like a thread with its own GVL, so Ractors really do run Ruby
# code in parallel on several cores. To make that safe, Ractors share almost
# nothing: they pass messages, and only frozen, unchangeable objects can be
# shared between them. Ractors are still marked experimental.
#
# Run: ./run 192

Warning[:experimental] = false # hide the "experimental" warning

def work(n) = (1..n).sum { it * it }

started = Time.now
4.times { work(2_000_000) }
puts format("one by one:  %.2fs", Time.now - started)

started = Time.now
ractors = 4.times.map { Ractor.new { work(2_000_000) } }
ractors.map(&:value)
puts format("in Ractors:  %.2fs", Time.now - started)

# Pass data in as arguments. Objects that are not frozen are copied.
doubler = Ractor.new([1, 2, 3]) { |list| list.map { it * 2 } }
p doubler.value

# A Ractor::Port is a mailbox other Ractors can send to.
port = Ractor::Port.new
Ractor.new(port) { |out| 3.times { out << "message #{it}" } }
3.times { p port.receive }

# A Ractor's block cannot use the local variables around it.
numbers = [1, 2, 3]
# Ractor.new { numbers.sum } # ERROR ArgumentError: can not isolate a Proc because it accesses outer variables (numbers).
p Ractor.new(numbers) { |list| list.sum }.value # pass them in instead

# TRY IT: run it a few times. How many cores does your computer have?
