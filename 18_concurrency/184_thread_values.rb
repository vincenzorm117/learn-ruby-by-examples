# 184: Getting a result from a thread
#
# `value` waits for a thread, like join, and gives back the value of its
# block. If the thread raised an error, `value` (and `join`) raise it again
# in the thread that asked, so errors are not lost.
#
# Run: ./run 184

def slow_square(n)
  sleep 0.1
  n * n
end

started = Time.now
threads = [2, 3, 4].map { |n| Thread.new { slow_square(n) } }
p threads.map(&:value) # [4, 9, 16]
puts "took about #{(Time.now - started).round(1)}s, not 0.3s"

failing = Thread.new { raise ArgumentError, "bad input" }
failing.report_on_exception = false # do not print the error as it happens
begin
  failing.value
rescue ArgumentError => e
  puts "the thread failed: #{e.message}"
end

# TRY IT: remove the report_on_exception line and run it again.
