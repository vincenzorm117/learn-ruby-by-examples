# Worked answers for quiz 21: Open classes
#
# There is often more than one good answer. If the checks pass, yours is fine.

class Playlist
  attr_reader :songs

  def initialize(songs)
    @songs = songs
  end
end

# Playlist is reopened here, as if in another file.
class Playlist
  # 1. Produce the number of songs. (Lesson 206)
  def size
    songs.size
  end

  # 2. Produce a new Playlist with the songs in reverse order. (Lesson 206)
  def reversed
    Playlist.new(songs.reverse)
  end
end

module NumberWords
  refine Integer do
    # 3. Produce the number in words for 0 to 3 ("zero" to "three"), and the
    # digits as text for anything else. (Lesson 208)
    def in_words
      %w[zero one two three][self] || to_s
    end
  end
end

using NumberWords

# 4. Produce the words for each number, using the refinement above. (Lesson
# 208)
def all_in_words(numbers)
  numbers.map(&:in_words)
end
