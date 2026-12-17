# Worked answers for quiz 11: Modules
#
# There is often more than one good answer. If the checks pass, yours is fine.

module Units
  KM_PER_MILE = 1.609344

  # 1. Produce the number of miles in the given kilometres. Call it as
  # Units.km_to_miles(10). (Lesson 120)
  def self.km_to_miles(km)
    km / KM_PER_MILE
  end

  class Distance
    attr_reader :km

    def initialize(km)
      @km = km
    end

    # 2. Produce the distance in miles, using KM_PER_MILE without writing
    # Units:: in front. (Lesson 119)
    def miles
      km / KM_PER_MILE
    end
  end
end

# 3. Produce a Units::Distance of the given kilometres. (Lesson 119)
def distance(km)
  Units::Distance.new(km)
end

module Slug
  module_function

  # 4. Produce the text in lowercase with spaces turned into dashes, like
  # "hello-world" for "Hello World". Call it as Slug.make(text). (Lesson 120)
  def make(text)
    text.downcase.split.join("-")
  end
end

module Secret
  KEY = "s3cret"
  private_constant :KEY

  # 5. Produce true if the guess equals the hidden KEY. (Lesson 123)
  def self.correct?(guess)
    guess == KEY
  end
end

# 6. Produce the text as JSON, using the json library from the standard
# library. Hint: JSON.generate. (Lesson 124)
require "json"

def to_json_text(data)
  JSON.generate(data)
end

# 7. Produce the data from JSON text, with symbols as keys. (Lesson 124)
def from_json_text(text)
  JSON.parse(text, symbolize_names: true)
end

# 8. Produce the full name of the class, including its namespace, like
# "Units::Distance". (Lesson 122)
def full_name(klass)
  klass.name
end
