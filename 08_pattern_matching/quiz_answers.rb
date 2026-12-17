# Worked answers for quiz 8: Pattern matching
#
# There is often more than one good answer. If the checks pass, yours is fine.

DIRECTIONS = %i[north east south west].freeze

# 1. Produce the direction after turning right: north becomes east, and west
# becomes north. Use the DIRECTIONS list. (Lesson 082)
def turn_right(direction)
  DIRECTIONS[(DIRECTIONS.index(direction) + 1) % 4]
end

# 2. Produce "zero", "one", "many" for 0, 1 and anything bigger. (Lesson
# 083)
def how_many(n)
  case n
  in 0 then "zero"
  in 1 then "one"
  in Integer then "many"
  end
end

# 3. Produce the opposite of :up, :down, :left or :right. Anything else must
# raise NoMatchingPatternError. (Lesson 084)
def opposite(direction)
  case direction
  in :up then :down
  in :down then :up
  in :left then :right
  in :right then :left
  end
end

# 4. Produce :vowel for a, e, i, o and u, and :consonant for any other
# letter. (Lesson 085)
def letter_kind(letter)
  case letter
  in "a" | "e" | "i" | "o" | "u" then :vowel
  else :consonant
  end
end

# 5. Produce "F" below 50, "C" from 50 to 69, "B" from 70 to 84 and "A" from
# 85. Use ranges in the patterns. (Lesson 085)
def grade(score)
  case score
  in ...50 then "F"
  in 50...70 then "C"
  in 70...85 then "B"
  in 85.. then "A"
  end
end

# 6. Produce the sum of a list of exactly two numbers, or nil for any other
# list. (Lesson 086)
def pair_sum(list)
  case list
  in [a, b] then a + b
  else nil
  end
end

# 7. Produce the first and last elements as a pair, or nil if the list has
# fewer than two. (Lesson 086)
def ends(list)
  case list
  in [first, *, last] then [first, last]
  else nil
  end
end

# 8. The command is a list like [:move, 3], [:turn, :left] or [:stop].
# Produce "move 3", "turn left" or "stop". (Lesson 086)
def run_command(command)
  case command
  in [:move, Integer => steps] then "move #{steps}"
  in [:turn, :left | :right => side] then "turn #{side}"
  in [:stop] then "stop"
  end
end

# 9. Produce the name from a hash like { name: "Ada" }, or "anonymous" if
# there is no :name key. (Lesson 087)
def name_of(person)
  case person
  in { name: } then name
  else "anonymous"
  end
end

# 10. Produce the city from data shaped like { address: { city: "Oslo" } },
# or nil if it is not there. (Lesson 087)
def city_of(data)
  case data
  in { address: { city: } } then city
  else nil
  end
end

# 11. Produce "ok: BODY" for a response like { status: 200, body: "..." },
# "not found" for status 404, and "error 500" (with the status) for any
# status of 500 or above. (Lesson 087)
def handle(response)
  case response
  in { status: 200, body: } then "ok: #{body}"
  in { status: 404 } then "not found"
  in { status: 500.. => status } then "error #{status}"
  end
end

# 12. Produce "small" for integers below 10, "big" for integers from 10, and
# "not a number" otherwise. (Lesson 088)
def size_of(value)
  case value
  in Integer => n if n < 10 then "small"
  in Integer then "big"
  else "not a number"
  end
end

# 13. Produce "same" if the two elements of the pair are equal, and
# "different" otherwise. Use a guard. (Lesson 089)
def same_or_different(pair)
  case pair
  in [a, b] if a == b then "same"
  in [_, _] then "different"
  end
end

# 14. Produce true if the value equals the target, using the pin operator.
# (Lesson 090)
def matches_target?(value, target)
  case value
  in ^target then true
  else false
  end
end

# 15. Produce the element that comes right after :start in the list, or nil
# if there is none. Use a find pattern. (Lesson 091)
def after_start(list)
  case list
  in [*, :start, after, *] then after
  else nil
  end
end

# 16. Produce the user name from the first :login event in a list of events
# like { type: :login, user: "ada" }, or nil. (Lesson 091)
def first_login(events)
  case events
  in [*, { type: :login, user: }, *] then user
  else nil
  end
end

Coin = Data.define(:value)
Note = Data.define(:value, :currency)
Voucher = Data.define(:code)

# 17. Produce the money value of a payment: a Coin's value, a Note's value,
# or 0 for a Voucher. (Lesson 092)
def payment_value(payment)
  case payment
  in Coin[value:] then value
  in Note[value:, currency: _] then value
  in Voucher then 0
  end
end

class Range3
  attr_reader :low, :high

  def initialize(low, high)
    @low = low
    @high = high
  end

  # 18. Make Range3 match array patterns like [low, high]. (Lesson 093)
  def deconstruct
    [low, high]
  end

  # 19. Make Range3 match hash patterns like { low:, high: }. (Lesson 093)
  def deconstruct_keys(_keys)
    { low:, high: }
  end
end

# 20. Produce true if the data is a hash with an Integer :id, using `in`.
# (Lesson 094)
def has_id?(data)
  data in { id: Integer }
end

# 21. Take apart the list [name, [x, y]] with => and produce "name at x,y".
# (Lesson 094)
def place(entry)
  entry => [name, [x, y]]
  "#{name} at #{x},#{y}"
end

# 22. Produce the length of the text, or 0 if it is nil. Use &. and ||.
# (Lesson 095)
def safe_length(text)
  text&.length || 0
end
