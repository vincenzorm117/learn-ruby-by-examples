# 177: Remembering things about objects without keeping them alive
#
# An ObjectSpace::WeakKeyMap looks up by key, like a Hash, but does not keep
# its keys alive. When a key is collected, its entry disappears. That lets you
# attach extra data to objects you do not own, without leaking memory.
#
# Run: ./run 177

notes = ObjectSpace::WeakKeyMap.new

class Document
  def initialize(title) = @title = title
end

kept = Document.new("kept")
notes[kept] = "reviewed by Ada"

def add_temporary_note(notes)
  notes[Document.new("temporary")] = "draft" # nothing else holds this one
end
add_temporary_note(notes)

p notes[kept]       # "reviewed by Ada"
p notes.key?(kept)  # true
p notes             # inspect shows how many entries there are
10.times { GC.start }
p notes             # the temporary document's entry has most likely gone

# A plain Hash would keep every key alive for as long as the Hash lives.
strong = {}
strong[Document.new("held")] = "held forever"
GC.start
p strong.size # 1: the Hash keeps its document alive

# TRY IT: set kept = nil, run GC.start, and try to look the note up again.
# (You cannot: you no longer have a key to ask with.)
