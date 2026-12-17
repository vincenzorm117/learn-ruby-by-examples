# 133: prepend: wrapping existing methods
#
# `prepend` puts a module in front of the class in the lookup order, so its
# methods run first. They can call `super` to run the class's own method.
# This wraps behaviour around methods without changing them.
#
# Run: ./run 133

module Timing
  def run(*)
    started = Time.now
    result = super
    puts "  (#{self.class.name}#run took #{((Time.now - started) * 1000).round(1)} ms)"
    result
  end
end

class Report
  prepend Timing

  def run(rows)
    sleep 0.01
    "report with #{rows} rows"
  end
end

puts Report.new.run(10)
p Report.ancestors.take(2) # [Timing, Report]: Timing comes first

# TRY IT: change prepend to include. Does Timing still run? Why not?
