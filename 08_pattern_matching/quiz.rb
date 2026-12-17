# Quiz 8: Pattern matching (lessons 082-095)
#
# Replace each `todo` with your own code, then run: ./quiz 8
# Check just one challenge, such as number 3: ./quiz 8 3
# Worked answers: quiz_answers.rb, next to this file
#
# Use `case ... in` wherever you can: that is the point of this quiz.

DIRECTIONS = %i[north east south west].freeze

# 1. Produce the direction after turning right: north becomes east, and west
# becomes north. Use the DIRECTIONS list. (Lesson 082)
def turn_right(direction)
  todo
end

# 2. Produce "zero", "one", "many" for 0, 1 and anything bigger. (Lesson
# 083)
def how_many(n)
  todo
end

# 3. Produce the opposite of :up, :down, :left or :right. Anything else must
# raise NoMatchingPatternError. (Lesson 084)
def opposite(direction)
  todo
end

# 4. Produce :vowel for a, e, i, o and u, and :consonant for any other
# letter. (Lesson 085)
def letter_kind(letter)
  todo
end

# 5. Produce "F" below 50, "C" from 50 to 69, "B" from 70 to 84 and "A" from
# 85. Use ranges in the patterns. (Lesson 085)
def grade(score)
  todo
end

# 6. Produce the sum of a list of exactly two numbers, or nil for any other
# list. (Lesson 086)
def pair_sum(list)
  todo
end

# 7. Produce the first and last elements as a pair, or nil if the list has
# fewer than two. (Lesson 086)
def ends(list)
  todo
end

# 8. The command is a list like [:move, 3], [:turn, :left] or [:stop].
# Produce "move 3", "turn left" or "stop". (Lesson 086)
def run_command(command)
  todo
end

# 9. Produce the name from a hash like { name: "Ada" }, or "anonymous" if
# there is no :name key. (Lesson 087)
def name_of(person)
  todo
end

# 10. Produce the city from data shaped like { address: { city: "Oslo" } },
# or nil if it is not there. (Lesson 087)
def city_of(data)
  todo
end

# 11. Produce "ok: BODY" for a response like { status: 200, body: "..." },
# "not found" for status 404, and "error 500" (with the status) for any
# status of 500 or above. (Lesson 087)
def handle(response)
  todo
end

# 12. Produce "small" for integers below 10, "big" for integers from 10, and
# "not a number" otherwise. (Lesson 088)
def size_of(value)
  todo
end

# 13. Produce "same" if the two elements of the pair are equal, and
# "different" otherwise. Use a guard. (Lesson 089)
def same_or_different(pair)
  todo
end

# 14. Produce true if the value equals the target, using the pin operator.
# (Lesson 090)
def matches_target?(value, target)
  todo
end

# 15. Produce the element that comes right after :start in the list, or nil
# if there is none. Use a find pattern. (Lesson 091)
def after_start(list)
  todo
end

# 16. Produce the user name from the first :login event in a list of events
# like { type: :login, user: "ada" }, or nil. (Lesson 091)
def first_login(events)
  todo
end

Coin = Data.define(:value)
Note = Data.define(:value, :currency)
Voucher = Data.define(:code)

# 17. Produce the money value of a payment: a Coin's value, a Note's value,
# or 0 for a Voucher. (Lesson 092)
def payment_value(payment)
  todo
end

class Range3
  attr_reader :low, :high

  def initialize(low, high)
    @low = low
    @high = high
  end

  # 18. Make Range3 match array patterns like [low, high]. (Lesson 093)
  def deconstruct
    todo
  end

  # 19. Make Range3 match hash patterns like { low:, high: }. (Lesson 093)
  def deconstruct_keys(_keys)
    todo
  end
end

# 20. Produce true if the data is a hash with an Integer :id, using `in`.
# (Lesson 094)
def has_id?(data)
  todo
end

# 21. Take apart the list [name, [x, y]] with => and produce "name at x,y".
# (Lesson 094)
def place(entry)
  todo
end

# 22. Produce the length of the text, or 0 if it is nil. Use &. and ||.
# (Lesson 095)
def safe_length(text)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "turn_right" do
  assert_equal :east, turn_right(:north)
  assert_equal :north, turn_right(:west)
end

check 2, "how_many" do
  assert_equal "zero", how_many(0)
  assert_equal "one", how_many(1)
  assert_equal "many", how_many(7)
end

check 3, "opposite" do
  assert_equal :down, opposite(:up)
  assert_equal :left, opposite(:right)
  assert_raises(NoMatchingPatternError) { opposite(:sideways) }
end

check 4, "letter_kind" do
  assert_equal :vowel, letter_kind("e")
  assert_equal :consonant, letter_kind("z")
end

check 5, "grade" do
  assert_equal "F", grade(49)
  assert_equal "C", grade(50)
  assert_equal "B", grade(84)
  assert_equal "A", grade(85)
end

check 6, "pair_sum" do
  assert_equal 7, pair_sum([3, 4])
  assert_nil pair_sum([1, 2, 3])
  assert_nil pair_sum([])
end

check 7, "ends" do
  assert_equal [1, 4], ends([1, 2, 3, 4])
  assert_equal [1, 2], ends([1, 2])
  assert_nil ends([1])
end

check 8, "run_command" do
  assert_equal "move 3", run_command([:move, 3])
  assert_equal "turn left", run_command([:turn, :left])
  assert_equal "stop", run_command([:stop])
end

check 9, "name_of" do
  assert_equal "Ada", name_of({ name: "Ada", age: 36 })
  assert_equal "anonymous", name_of({ age: 3 })
end

check 10, "city_of" do
  assert_equal "Oslo", city_of({ address: { city: "Oslo", zip: "0150" } })
  assert_nil city_of({ address: {} })
  assert_nil city_of({})
end

check 11, "handle" do
  assert_equal "ok: hi", handle({ status: 200, body: "hi" })
  assert_equal "not found", handle({ status: 404 })
  assert_equal "error 503", handle({ status: 503, body: "" })
end

check 12, "size_of" do
  assert_equal "small", size_of(3)
  assert_equal "big", size_of(10)
  assert_equal "not a number", size_of("3")
end

check 13, "same_or_different" do
  assert_equal "same", same_or_different([2, 2])
  assert_equal "different", same_or_different([2, 3])
end

check 14, "matches_target?" do
  assert_equal true, matches_target?(5, 5)
  assert_equal false, matches_target?(5, 6)
end

check 15, "after_start" do
  assert_equal 3, after_start([1, 2, :start, 3, 4])
  assert_nil after_start([1, :start])
  assert_nil after_start([1, 2])
end

check 16, "first_login" do
  events = [{ type: :view }, { type: :login, user: "ada" }, { type: :login, user: "bob" }]
  assert_equal "ada", first_login(events)
  assert_nil first_login([{ type: :view }])
end

check 17, "payment_value" do
  assert_equal 2, payment_value(Coin.new(2))
  assert_equal 20, payment_value(Note.new(20, "EUR"))
  assert_equal 0, payment_value(Voucher.new("XMAS"))
end

check 18, "Range3#deconstruct" do
  result = case Range3.new(1, 5)
           in [low, high] then high - low
           end
  assert_equal 4, result
end

check 19, "Range3#deconstruct_keys" do
  result = case Range3.new(1, 5)
           in { low:, high: } then low + high
           end
  assert_equal 6, result
end

check 20, "has_id?" do
  assert_equal true, has_id?({ id: 7, name: "x" })
  assert_equal false, has_id?({ id: "7" })
  assert_equal false, has_id?([7])
end

check 21, "place" do
  assert_equal "home at 3,4", place(["home", [3, 4]])
  assert_raises(NoMatchingPatternError) { place(["home"]) }
end

check 22, "safe_length" do
  assert_equal 3, safe_length("abc")
  assert_equal 0, safe_length(nil)
end
