# 091: Finding a match anywhere in an array
#
# `[*, pattern, *]` looks for an element matching the pattern anywhere in the
# array. Name the stars to capture what comes before and after it.
#
# Run: ./run 91

events = [
  { type: :login, user: "ada" },
  { type: :view, page: "/home" },
  { type: :error, code: 500 },
  { type: :logout, user: "ada" }
]

case events
in [*, { type: :error, code: }, *]
  puts "found an error with code #{code}"
end

case [1, 2, 99, 3, 4]
in [*before, 90.. => big, *after]
  puts "#{big} came after #{before} and before #{after}"
end

# TRY IT: look for the first event with a :page key and print the page.
