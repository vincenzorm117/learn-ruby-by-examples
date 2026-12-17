# Quiz 16: Memory (lessons 173-177)
#
# Replace each `todo` with your own code, then run: ./quiz 16
# Check just one challenge, such as number 3: ./quiz 16 3
# Worked answers: quiz_answers.rb, next to this file

# 1. Produce how many garbage collections ran while the block ran. Hint:
# GC.count. (Lesson 173)
def collections_during
  todo
end

# 2. Produce how many live objects of the class there are. (Lesson 173)
def live_objects(klass)
  todo
end

# 3. Add "open" to the log, yield, and add "close" to the log afterwards,
# even if the block raises. Produce the block's value. (Lesson 174)
def with_resource(log)
  todo
end

# 4. Produce a proc that adds "deleted PATH" to the log. It is meant to be a
# finalizer, so it must not refer to any object other than its arguments.
# (Lesson 175)
def deleter(path, log)
  todo
end

# 5. Produce a WeakRef to the object. (Lesson 176)
require "weakref"

def weak(object)
  todo
end

# 6. Produce an ObjectSpace::WeakKeyMap holding the given pairs of keys and
# values. (Lesson 177)
def weak_notes(pairs)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "collections_during" do
  assert collections_during { 2.times { GC.start } } >= 2, "expected at least 2 collections"
  assert_equal 0, collections_during { 1 + 1 }
end

check 2, "live_objects" do
  thing = Class.new
  kept = Array.new(3) { thing.new }
  assert_equal 3, live_objects(thing)
  assert_equal 3, kept.size
end

check 3, "with_resource" do
  log = []
  assert_equal 42, with_resource(log) { 42 }
  assert_raises(RuntimeError) { with_resource(log) { raise "boom" } }
  assert_equal %w[open close open close], log
end

check 4, "deleter" do
  log = []
  finalizer = deleter("/tmp/x", log)
  finalizer.call(12345)
  assert_equal ["deleted /tmp/x"], log
end

check 5, "weak" do
  text = "kept alive"
  ref = weak(text)
  assert ref.weakref_alive?, "the object is still referenced, so it is alive"
  assert_equal 10, ref.length
end

check 6, "weak_notes" do
  a = Object.new
  b = Object.new
  notes = weak_notes([[a, 1], [b, 2]])
  assert_equal ObjectSpace::WeakKeyMap, notes.class
  assert_equal 1, notes[a]
  assert_equal 2, notes[b]
end
