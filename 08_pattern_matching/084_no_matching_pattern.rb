# 084: When no pattern matches
#
# A `case ... in` with no matching pattern and no `else` raises
# NoMatchingPatternError. That is stricter than `case ... when`, which
# quietly gives nil, and it catches values you forgot to handle.
#
# Run: ./run 84

def next_light(light)
  case light
  in :red then :green
  in :green then :amber
  in :amber then :red
  end
end

p next_light(:red)
# p next_light(:blue) # ERROR NoMatchingPatternError: :blue

def describe(light)
  case light
  in :red | :amber then "stop"
  in :green then "go"
  else "broken light"
  end
end

p describe(:blue) # the else catches everything else

# TRY IT: uncomment the ERROR line, then compare with a `case ... when`
# version, which gives nil.
