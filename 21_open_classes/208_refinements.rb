# 208: Refinements: patches with a limited reach
#
# A refinement is a monkey patch that only applies where you ask for it.
# Define it with `refine` inside a module, and switch it on with `using`.
# It then applies from that line to the end of the file (or module), and
# nowhere else, so other code never sees it.
#
# Run: ./run 208

module Shouting
  refine String do
    def shout = "#{upcase}!"
  end
end

module Report
  def self.title(text)
    text.shout
  rescue NoMethodError
    "Report cannot see shout"
  end
end

# "hello".shout # ERROR NoMethodError: undefined method 'shout' for an instance of String

using Shouting

p "hello".shout          # works from here on in this file
p Report.title("report") # Report was written above `using`, so it cannot see it

# Any other file that wants shout must say `using Shouting` too.

# TRY IT: move `using Shouting` to the top of the file. What changes?
