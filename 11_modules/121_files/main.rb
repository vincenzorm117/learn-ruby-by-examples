# 121: Code in several files
#
# `require_relative "greetings"` runs greetings.rb, found next to this file,
# so that what it defines can be used here. A file is only loaded once, even
# if several files require it. This lesson is a folder: this file starts it.
#
# Run: ./run 121

require_relative "greetings"

puts Greetings.hello("Ada")
puts Greetings.goodbye("Ada")

require_relative "greetings" # already loaded, so nothing happens
p require_relative("greetings") # false: it did not need loading again

# require_relative "farewells" # ERROR LoadError: cannot load such file

# TRY IT: add a method to greetings.rb and call it from here.
