# 014: Constants
#
# A name that starts with a capital letter is a constant. By convention it is
# written in SCREAMING_SNAKE_CASE. Ruby lets you reassign a constant, but warns
# you, because that is almost always a mistake.
#
# Run: ./run 14

SECONDS_PER_MINUTE = 60
MINUTES_PER_HOUR = 60
SECONDS_PER_HOUR = SECONDS_PER_MINUTE * MINUTES_PER_HOUR

puts "An hour has #{SECONDS_PER_HOUR} seconds."

# SECONDS_PER_MINUTE = 61 # WARNING: already initialized constant SECONDS_PER_MINUTE

# A constant only stops reassignment. The value itself can still change,
# unless it is frozen. Lesson 053 covers freeze.
COLOURS = ["red", "green"]
COLOURS << "blue"
p COLOURS

PRIMES = [2, 3, 5].freeze
# PRIMES << 7 # ERROR FrozenError: can't modify frozen Array: [2, 3, 5]

# TRY IT: uncomment the WARNING line. Does the program stop?
