# 118: Many results at once
#
# When processing many items, one failure should often not stop the rest.
# Rescue inside the loop and keep each outcome as a value, so you can report
# the successes and the failures separately at the end.
#
# Run: ./run 118

Ok = Data.define(:value)
Failed = Data.define(:input, :error)

def parse_all(inputs)
  inputs.map do |input|
    Ok.new(Integer(input))
  rescue ArgumentError => e
    Failed.new(input, e.message)
  end
end

results = parse_all(%w[10 20 x 40 y])
good, bad = results.partition { |result| result.is_a?(Ok) }

puts "total: #{good.sum(&:value)}"
bad.each { |failure| puts "could not parse #{failure.input.inspect}" }

# Pattern matching (lesson 092) reads each outcome.
results.each do |result|
  case result
  in Ok[value] then print value, " "
  in Failed[input, _] then print "(#{input}) "
  end
end
puts

# If you want all or nothing, let the first error stop everything instead.
begin
  p %w[1 2 x].map { |s| Integer(s) }
rescue ArgumentError
  puts "one bad input spoils the batch"
end

# TRY IT: make parse_all also reject negative numbers as failures.
