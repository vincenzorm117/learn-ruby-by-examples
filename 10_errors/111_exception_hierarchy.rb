# 111: The family of errors
#
# Every error is a subclass of Exception. Ordinary errors descend from
# StandardError, and a bare `rescue` catches only those. The others, such as
# Interrupt (Ctrl-C) and SystemExit (from `exit`), should normally be left
# alone, so never write `rescue Exception`.
#
# Run: ./run 111

def tree(klass, depth = 0)
  puts "#{"  " * depth}#{klass}"
end

[
  [Exception, 0], [NoMemoryError, 1], [ScriptError, 1], [SignalException, 1],
  [Interrupt, 2], [StandardError, 1], [ArgumentError, 2], [IOError, 2],
  [IndexError, 2], [KeyError, 3], [StopIteration, 3], [NameError, 2],
  [NoMethodError, 3], [RuntimeError, 2], [FrozenError, 3], [TypeError, 2],
  [ZeroDivisionError, 2], [SystemExit, 1]
].each { |klass, depth| tree(klass, depth) }

p KeyError.ancestors.take_while { |k| k != Object }

begin
  exit
rescue
  puts "never printed: a bare rescue does not catch SystemExit"
ensure
  puts "exiting, as asked" # ensure: next lesson
end

# TRY IT: change `rescue` to `rescue Exception`. Does the program still exit?
