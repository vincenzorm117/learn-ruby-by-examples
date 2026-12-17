# 112: ensure and else
#
# Code in `ensure` runs whether the begin part succeeded or raised, so it is
# where cleanup goes. Code in `else` runs only if nothing was raised. The
# full order is begin, rescue, else, ensure.
#
# Run: ./run 112

def attempt(divisor)
  puts "  starting"
  result = 10 / divisor
rescue ZeroDivisionError
  puts "  rescued"
  nil
else
  puts "  no error, so else runs"
  result
ensure
  puts "  ensure always runs" # its value is ignored
end

puts "with 2:"
p attempt(2)
puts "with 0:"
p attempt(0)

# ensure even runs when the error is not rescued.
begin
  begin
    raise "boom"
  ensure
    puts "cleaning up before the error goes on"
  end
rescue => e
  puts "outer rescue got: #{e.message}"
end

# TRY IT: put `return 99` inside the ensure. What does attempt(2) give? (Do
# not do this in real code: it swallows errors.)
