# 063: Combining arrays
#
# Arrays have operators that build new arrays: `+` joins, `-` removes, `&`
# keeps what is in both, `|` keeps everything once, and `*` repeats. Other
# methods sort, reverse, flatten and remove duplicates.
#
# Run: ./run 63

a = [1, 2, 3, 3]
b = [3, 4]

p a + b      # [1, 2, 3, 3, 3, 4]
p a - b      # [1, 2]
p a & b      # [3]
p a | b      # [1, 2, 3, 4]
p b * 2      # [3, 4, 3, 4]
p a.uniq     # [1, 2, 3]

p [3, 1, 2].sort     # [1, 2, 3]
p [3, 1, 2].reverse  # [2, 1, 3]
p [[1, 2], [3, [4]]].flatten # [1, 2, 3, 4]
p [1, 2, 3].sum      # 6
p [4, 9, 1].max      # 9
p %w[a b c].join("-") # "a-b-c"
p [1, 2, 3, 4].rotate # [2, 3, 4, 1]

# == compares arrays element by element.
p [1, 2] == [1, 2]  # true

# TRY IT: what is [1, 2] * ", "? (* with text joins.)
