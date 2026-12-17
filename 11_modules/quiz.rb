# Quiz 11: Modules (lessons 119-124)
#
# Replace each `todo` with your own code, then run: ./quiz 11
# Check just one challenge, such as number 3: ./quiz 11 3
# Worked answers: quiz_answers.rb, next to this file

module Units
  KM_PER_MILE = 1.609344

  # 1. Produce the number of miles in the given kilometres. Call it as
  # Units.km_to_miles(10). (Lesson 120)
  def self.km_to_miles(km)
    todo
  end

  class Distance
    attr_reader :km

    def initialize(km)
      @km = km
    end

    # 2. Produce the distance in miles, using KM_PER_MILE without writing
    # Units:: in front. (Lesson 119)
    def miles
      todo
    end
  end
end

# 3. Produce a Units::Distance of the given kilometres. (Lesson 119)
def distance(km)
  todo
end

module Slug
  module_function

  # 4. Produce the text in lowercase with spaces turned into dashes, like
  # "hello-world" for "Hello World". Call it as Slug.make(text). (Lesson 120)
  def make(text)
    todo
  end
end

module Secret
  KEY = "s3cret"
  private_constant :KEY

  # 5. Produce true if the guess equals the hidden KEY. (Lesson 123)
  def self.correct?(guess)
    todo
  end
end

# 6. Produce the text as JSON, using the json library from the standard
# library. Hint: JSON.generate. (Lesson 124)
require "json"

def to_json_text(data)
  todo
end

# 7. Produce the data from JSON text, with symbols as keys. (Lesson 124)
def from_json_text(text)
  todo
end

# 8. Produce the full name of the class, including its namespace, like
# "Units::Distance". (Lesson 122)
def full_name(klass)
  todo
end

# ---------------------------------------------------------------------------
# The checks that test your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

check 1, "Units.km_to_miles" do
  assert_in_delta 6.2137, Units.km_to_miles(10)
end

check 2, "Units::Distance#miles" do
  assert_in_delta 3.1069, Units::Distance.new(5).miles
end

check 3, "distance" do
  d = distance(3)
  assert_equal Units::Distance, d.class
  assert_equal 3, d.km
end

check 4, "Slug.make" do
  assert_equal "hello-world", Slug.make("Hello World")
  assert_equal "a-b-c", Slug.make(" A  b C ")
end

check 5, "Secret.correct?" do
  assert_equal true, Secret.correct?("s3cret")
  assert_equal false, Secret.correct?("guess")
  assert_raises(NameError) { Secret::KEY }
end

check 6, "to_json_text" do
  assert_equal '{"a":1,"b":[true,null]}', to_json_text({ a: 1, b: [true, nil] })
end

check 7, "from_json_text" do
  assert_equal({ name: "Ada", langs: ["Ruby"] }, from_json_text('{"name":"Ada","langs":["Ruby"]}'))
end

check 8, "full_name" do
  assert_equal "Units::Distance", full_name(Units::Distance)
  assert_equal "String", full_name(String)
end
