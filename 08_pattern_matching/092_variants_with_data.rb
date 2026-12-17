# 092: Choices that carry data
#
# Sometimes each choice carries different data: a circle has a radius, a
# rectangle a width and a height. Give each choice its own small Data class,
# and use `case ... in` with the class to both pick the branch and take out
# the fields.
#
# Run: ./run 92

Circle = Data.define(:radius)
Rectangle = Data.define(:width, :height)
Triangle = Data.define(:base, :height)

def area(shape)
  case shape
  in Circle[radius:] then Math::PI * radius**2
  in Rectangle[width:, height:] then width * height
  in Triangle(base, height) then base * height / 2.0 # by position, too
  end
end

shapes = [Circle.new(1), Rectangle.new(2, 3), Triangle.new(4, 5)]
shapes.each { |shape| puts "#{shape.inspect}: #{area(shape).round(2)}" }

# Matching on a field's value as well.
case Rectangle.new(3, 3)
in Rectangle[width:, height: ^width] then puts "a square of side #{width}"
end

# TRY IT: add Square = Data.define(:side), and a branch for it in area.
