# 186: Race conditions
#
# `count += 1` is three steps: read count, add one, write it back. If one
# thread is paused between the read and the write, and another thread
# changes count in that gap, one of the updates is lost. The GVL does not
# prevent this, because a thread can be paused between any two steps.
#
# Run: ./run 186

count = 0
threads = 10.times.map do
  Thread.new do
    100.times do
      current = count
      sleep 0 # let another thread run here, as can happen at any moment
      count = current + 1
    end
  end
end
threads.each(&:join)

puts "expected 1000, got #{count}"

# TRY IT: remove the sleep 0. The result is often right, but nothing makes
# it so. The next lesson shows the fix.
