# 207: Monkey patching core classes
#
# Reopening a class you do not own, such as String or Integer, is called
# monkey patching. It is powerful and risky: the change applies to the whole
# program, every library included, and two libraries may patch the same
# method in different ways. Most Ruby code avoids it outside of small scripts.
#
# Run: ./run 207

class Integer
  def minutes = self * 60
end

p 5.minutes # 300: reads nicely...

class String
  def shout = "#{upcase}!"
end

p "hello".shout

# ...but here is the danger. This "improvement" breaks every library that
# relies on String#length counting characters.
class String
  alias original_length length
  def length = original_length * 2 # a silly change, made on purpose
end

p "abc".length # 6: wrong everywhere in the program now

# Put it back. (ruby -w warns about redefining a method, which can catch
# accidental patches.)
class String
  alias length original_length
end
p "abc".length # 3

# TRY IT: check whether a method exists before patching, with
# String.method_defined?(:shout). Why is that check not enough?
