# 082: A fixed set of choices
#
# Ruby has no enum keyword. A fixed set of choices is usually a set of
# symbols, such as :red, :amber and :green. Keep the allowed ones in a frozen
# list, so that you can check a value against it.
#
# Run: ./run 82

LIGHTS = %i[red amber green].freeze

def next_light(light)
  case light
  when :red then :green
  when :green then :amber
  when :amber then :red
  end
end

light = :red
4.times do
  print light, " -> "
  light = next_light(light)
end
puts light

p LIGHTS.include?(:blue) # false: not a valid light
p LIGHTS.index(:amber)   # 1: a number for each choice, if you need one

# TRY IT: what does next_light(:blue) give? Lesson 084 shows a stricter way.
