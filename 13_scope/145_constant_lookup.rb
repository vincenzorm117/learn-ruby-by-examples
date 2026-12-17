# 145: How constants are found
#
# A constant is looked up first in the modules your code is written inside
# (its lexical scope), from the innermost out, and then in the ancestors of
# the innermost class. `Module.nesting` shows the first list. Writing
# `class A::B` on one line skips A in that list, which can surprise you.
#
# Run: ./run 145

LIMIT = "top level"

module Outer
  LIMIT = "outer"

  class Inner
    def limit = LIMIT # found in Outer, before the top level
    def nesting = Module.nesting
  end
end

class Outer::Compact
  def limit = LIMIT # Outer is not in the lexical scope here!
  def nesting = Module.nesting
end

p Outer::Inner.new.limit     # "outer"
p Outer::Inner.new.nesting   # [Outer::Inner, Outer]
p Outer::Compact.new.limit   # "top level"
p Outer::Compact.new.nesting # [Outer::Compact]

# Constants from a superclass are found too.
class Base
  GREETING = "hi"
end

class Child < Base
  def greet = GREETING
end
p Child.new.greet

# TRY IT: remove the top-level LIMIT. What does Outer::Compact.new.limit do?
