# 071: Other ways to write strings
#
# A heredoc writes text over several lines. `<<~` removes the common
# indentation, so the text can be indented with your code. %q and %Q write
# strings with other delimiters, which saves escaping quotes.
#
# Run: ./run 71

name = "Ada"

letter = <<~TEXT
  Dear #{name},
    Thank you for the engines.
  Yours, Charles
TEXT
puts letter

raw = <<~'TEXT'
  Single quotes around the end marker: no #{interpolation} here.
TEXT
puts raw

p %q(She said "it's fine") # like single quotes
p %Q(#{name} said "hi")    # like double quotes

p ?A              # "A": a one-character string
p "tab\there"     # escapes in double quotes
p "é"        # "é": a character by its Unicode number

# TRY IT: write a heredoc that lists three items, one per line.
