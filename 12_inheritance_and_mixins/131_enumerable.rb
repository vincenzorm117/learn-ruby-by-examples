# 131: Enumerable: list methods from each
#
# Define an `each` method that yields every element, include Enumerable, and
# your class gains map, select, sort, min, sum, include?, first, each_slice
# and dozens more. This is how Array, Hash, Range and Set get theirs.
#
# Run: ./run 131

class Playlist
  include Enumerable

  def initialize(*songs) = @songs = songs

  def each(&) # pass the block on: lesson 152
    @songs.each(&)
    self
  end
end

songs = Playlist.new("Alpha", "Bravo", "Charlie", "Delta")

p songs.map(&:upcase)
p songs.select { |song| song.length == 5 }
p songs.sort.reverse
p songs.include?("Bravo")
p songs.min_by(&:length)
p songs.first(2)
p songs.each_slice(2).to_a
p songs.to_a

# TRY IT: give Playlist a method that adds a song, and check that count sees
# it.
