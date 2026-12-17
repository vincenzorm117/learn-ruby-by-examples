# Quiz 21: Open classes (lessons 206-208)
#
# Replace each `todo` with your own code, then run: ./quiz 21
# Check just one challenge, such as number 3: ./quiz 21 3
# Worked answers: quiz_answers.rb, next to this file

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
    todo
  end

  # 2. Produce a new Playlist with the songs in reverse order. (Lesson 206)
  def reversed
    todo
  end
end

module NumberWords
  refine Integer do
    # 3. Produce the number in words for 0 to 3 ("zero" to "three"), and the
    # digits as text for anything else. (Lesson 208)
    def in_words
      todo
    end
  end
end

using NumberWords

# 4. Produce the words for each number, using the refinement above. (Lesson
# 208)
def all_in_words(numbers)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "Playlist#size" do
  assert_equal 2, Playlist.new(%w[a b]).size
end

check 2, "Playlist#reversed" do
  playlist = Playlist.new(%w[a b c])
  assert_equal %w[c b a], playlist.reversed.songs
  assert_equal %w[a b c], playlist.songs
end

check 3, "Integer#in_words" do
  assert_equal "two", 2.in_words
  assert_equal "42", 42.in_words
end

check 4, "all_in_words" do
  assert_equal %w[zero three 7], all_in_words([0, 3, 7])
end
