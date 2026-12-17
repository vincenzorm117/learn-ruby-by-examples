# 175: Finalizers: code that runs after an object is collected
#
# `ObjectSpace.define_finalizer` registers a proc to run once the GC has
# collected an object, or when the program exits. You cannot know when that
# will be, so use finalizers only as a safety net behind explicit cleanup.
# The proc must not refer to the object itself, or it would never be freed.
#
# Run: ./run 175

class TempFile
  def self.finalizer(path) = proc { puts "finalizer: deleting #{path}" }

  def initialize(path)
    @path = path
    ObjectSpace.define_finalizer(self, self.class.finalizer(path))
  end
end

TempFile.new("/tmp/a.txt")
TempFile.new("/tmp/b.txt")
puts "made two temp files, keeping no references to them"

GC.start
puts "after GC.start (they may or may not have been collected yet)"
puts "end of program: any finalizers left run now"

# TRY IT: keep a reference to one file in a variable. When does its
# finalizer run?
