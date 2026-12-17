# 009: Creating variables
#
# A variable comes into being the first time you assign to it with `=`. There
# is no keyword such as `let` or `var`. Names are written in snake_case:
# lowercase words joined by underscores.
#
# Run: ./run 9

language = "Ruby"
first_released = 1995
puts "#{language} first came out in #{first_released}."

# Assign a new value whenever you like.
first_released = first_released + 30
puts "Thirty years later it was #{first_released}."

# puts lenguage # ERROR NameError: undefined local variable or method 'lenguage'

# TRY IT: uncomment the ERROR line. Ruby even suggests the name you meant.
