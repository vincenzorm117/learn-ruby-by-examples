# 204: Building a small language with instance_eval
#
# `instance_eval` runs a block with self set to another object, so the
# block's bare method calls go to that object. That is how configuration
# blocks and other little languages (DSLs) read like plain sentences.
#
# Run: ./run 204

class Recipe
  attr_reader :title, :ingredients, :steps

  def self.build(title, &definition)
    recipe = new(title)
    recipe.instance_eval(&definition) # inside the block, self is the recipe
    recipe
  end

  def initialize(title)
    @title = title
    @ingredients = []
    @steps = []
  end

  def ingredient(name, amount) = @ingredients << "#{amount} #{name}"
  def step(text) = @steps << text

  def to_s
    [title, *ingredients.map { "- #{it}" }, *steps.each_with_index.map { |s, i| "#{i + 1}. #{s}" }].join("\n")
  end
end

pancakes = Recipe.build("Pancakes") do
  ingredient "flour", "200 g"
  ingredient "milk", "300 ml"
  ingredient "eggs", 2
  step "Whisk everything together"
  step "Fry in a hot pan"
end

puts pancakes

# instance_eval also reaches private state, so it can break encapsulation.
p "secret".instance_eval { size }

# TRY IT: add a `serves 4` line to the DSL.
