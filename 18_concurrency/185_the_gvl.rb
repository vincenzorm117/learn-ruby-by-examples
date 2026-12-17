# 185: Threads, waiting and the GVL
#
# In the standard Ruby (CRuby), only one thread runs Ruby code at a time: a
# lock called the GVL (global VM lock) makes sure of it. But a thread that is
# waiting, for the network, a file or sleep, lets go of the lock. So threads
# speed up waiting, but not calculating. Ractors (lesson 192) can calculate
# in parallel.
#
# Run: ./run 185

def time(label)
  started = Time.now
  yield
  puts format("%-22s %.2fs", label, Time.now - started)
end

def work = (1..2_000_000).sum { it * it }

time("waiting, one by one") { 4.times { sleep 0.2 } }
time("waiting, in threads") { 4.times.map { Thread.new { sleep 0.2 } }.each(&:join) }

time("working, one by one") { 4.times { work } }
time("working, in threads") { 4.times.map { Thread.new { work } }.each(&:join) }

# TRY IT: change the 4s to 8. Which pair of times changes, and how?
