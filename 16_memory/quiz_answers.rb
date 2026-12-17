# Worked answers for quiz 16: Memory
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Produce how many garbage collections ran while the block ran. Hint:
# GC.count. (Lesson 173)
def collections_during
  before = GC.count
  yield
  GC.count - before
end

# 2. Produce how many live objects of the class there are. (Lesson 173)
def live_objects(klass)
  ObjectSpace.each_object(klass).count
end

# 3. Add "open" to the log, yield, and add "close" to the log afterwards,
# even if the block raises. Produce the block's value. (Lesson 174)
def with_resource(log)
  log << "open"
  yield
ensure
  log << "close"
end

# 4. Produce a proc that adds "deleted PATH" to the log. It is meant to be a
# finalizer, so it must not refer to any object other than its arguments.
# (Lesson 175)
def deleter(path, log)
  proc { log << "deleted #{path}" }
end

# 5. Produce a WeakRef to the object. (Lesson 176)
require "weakref"

def weak(object)
  WeakRef.new(object)
end

# 6. Produce an ObjectSpace::WeakKeyMap holding the given pairs of keys and
# values. (Lesson 177)
def weak_notes(pairs)
  map = ObjectSpace::WeakKeyMap.new
  pairs.each { |key, value| map[key] = value }
  map
end
