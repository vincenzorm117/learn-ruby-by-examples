# 151: Block parameters
#
# A block lists its parameters between bars. When it is given one array but
# lists several names, the array is unpacked into them, which is how hashes
# give key and value. `it` names the single parameter of a short block, and
# _1, _2 name parameters by position.
#
# Run: ./run 151

{ ada: 36, tim: 9 }.each { |name, age| puts "#{name} is #{age}" }

pairs = [[1, :a], [2, :b]]
pairs.each { |number, letter| print number, letter, " " }
puts

# Parentheses take nested arrays apart.
[[1, [2, 3]]].each { |a, (b, c)| p [a, b, c] }

# it: the one parameter, without naming it.
p [1, 2, 3].map { it * 10 }
p %w[apple fig].select { it.length > 3 }

# Numbered parameters, for blocks with more than one.
p [[1, 2], [3, 4]].map { _1 + _2 }

# Blocks take defaults, splats and keywords too, like methods.
def call_with_three = yield(1, 2, 3)
p call_with_three { |first, *rest| rest }

# TRY IT: rewrite `{ |word| word.upcase }` with it.
