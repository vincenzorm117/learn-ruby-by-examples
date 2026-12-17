# 183: Starting a thread
#
# `Thread.new { ... }` runs the block alongside the rest of the program.
# `join` waits for a thread to finish. If the program reaches its end while
# threads are still running, they are stopped, so join the ones you need.
#
# Run: ./run 183

threads = 3.times.map do |i|
  Thread.new do
    3.times do |step|
      puts "thread #{i}, step #{step}"
      sleep 0.01 # give the others a turn
    end
  end
end

puts "main thread carries on while they run"
threads.each(&:join)
puts "all done"

# TRY IT: remove the join line. How much of the threads' output do you see?
