# 205: Changing classes from outside with class_eval
#
# `class_eval` runs a block as if it were inside the class body, so methods
# defined there become instance methods. Together with define_method, it
# lets code add methods to a class it is handed, for example from a list of
# fields read from a file.
#
# Run: ./run 205

def build_record_class(fields)
  Class.new do
    attr_accessor(*fields)

    define_method(:initialize) do |**values|
      values.each { |key, value| public_send("#{key}=", value) }
    end

    define_method(:to_h) { fields.to_h { [it, public_send(it)] } }
  end
end

Book = build_record_class(%i[title author year])
book = Book.new(title: "Dune", author: "Herbert", year: 1965)
p book.to_h

Book.class_eval do
  def age = 2026 - year
end
p book.age

# The same with a string of code: possible, but harder to read and check.
Book.class_eval <<~RUBY, __FILE__, __LINE__ + 1
  def shout = title.upcase
RUBY
p book.shout

# TRY IT: add a `fields` class method to the generated class that returns
# the list.
