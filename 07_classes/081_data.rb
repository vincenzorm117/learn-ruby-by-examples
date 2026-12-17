# 081: Data: values that never change
#
# `Data.define` is like Struct, but the objects are frozen and every
# attribute is required. That makes it a good fit for value objects such as
# money, coordinates and dates. `with` makes a changed copy.
#
# Run: ./run 81

Coordinate = Data.define(:lat, :lng) do
  def to_s = "#{lat}, #{lng}"
end

home = Coordinate.new(lat: 51.5, lng: -0.1)
also_home = Coordinate.new(51.5, -0.1) # positional arguments work too

p home
puts home
p home == also_home # true
p home.frozen?      # true

moved = home.with(lng: 2.35)
p moved
p home # unchanged

p home.to_h # {lat: 51.5, lng: -0.1}

# home.lat = 0 # ERROR NoMethodError: undefined method 'lat=' for an instance of Coordinate
# Coordinate.new(lat: 1) # ERROR ArgumentError: missing keyword: :lng

# TRY IT: define Money = Data.define(:amount, :currency) and make a copy in
# another currency.
