# 142: Blocks can see the variables around them
#
# Unlike a method, a block can read and change the local variables of the
# code around it. Variables first assigned inside a block are new for each
# run of the block, and disappear after it. Block parameters hide outer
# variables with the same name.
#
# Run: ./run 142

total = 0
[1, 2, 3].each { |n| total += n } # changes the outer total
p total # 6

[1, 2].each do |n|
  doubled = n * 2 # new each time round
  p doubled
end
# p doubled # ERROR NameError: undefined local variable or method 'doubled'

n = 100
[1, 2].each { |n| } # this n is the block's own, so the outer n is untouched
p n # 100

# Names after a ; in the bars are block-local, even if an outer one exists.
x = 10
[1, 2].each { |i; x| x = i } # without ; x, this would change the outer x
p x # 10

# TRY IT: remove `; x` and run it again.
