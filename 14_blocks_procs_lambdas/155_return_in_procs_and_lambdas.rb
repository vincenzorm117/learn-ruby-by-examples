# 155: What return means in a block
#
# In a lambda, `return` leaves the lambda, like in a method. In a proc or a
# plain block, `return` leaves the method the block was written in. That is
# useful for stopping a search early, and an error if that method has
# already finished. `next` always leaves just the block.
#
# Run: ./run 155

def first_negative(numbers)
  numbers.each do |n|
    return n if n.negative? # leaves first_negative entirely
  end
  nil
end

p first_negative([3, -1, -5]) # -1

def lambda_return
  check = ->(n) { return :big if n > 10; :small }
  "the lambda said #{check.call(50)}" # the method carries on
end

p lambda_return

p [1, 2, 3].map { |n| next 0 if n == 2; n } # next: [1, 0, 3]

def make_proc = proc { return 1 }
# make_proc.call # ERROR LocalJumpError: unexpected return

# TRY IT: in lambda_return, change -> to proc. What does the method give now?
