# 153: Procs
#
# A Proc is a block stored as an object. Make one with `proc { }` or
# `Proc.new { }`, then run it with `.call`, `.()` or `[]`. Procs are
# relaxed about arguments: missing ones become nil and extra ones are
# ignored, just like blocks.
#
# Run: ./run 153

say = proc { |word| "#{word}!" }

p say.call("hi")
p say.("hey")
p say["yo"]

p say.call     # "!": word is nil
p say.call("a", "b") # "a!": the extra argument is ignored

# A proc can be passed where a block is expected, with &.
exclaim = proc { |s| s.upcase }
p %w[a b].map(&exclaim)

p say.class      # Proc
p say.lambda?    # false
p say.arity      # 1

# TRY IT: make a proc that takes two numbers and adds them, then call it
# with three.
