# 161: filter_map and flat_map
#
# `filter_map` maps and drops the nil and false results in one step, which
# replaces `map` followed by `compact` or `select`. `flat_map` maps each
# element to a list and joins the lists into one.
#
# Run: ./run 161

inputs = %w[1 two 3 four 5]
p inputs.filter_map { Integer(it, exception: false) } # [1, 3, 5]

users = [{ name: "Ada", email: "ada@x.org" }, { name: "Tim" }, { name: "Bo", email: "bo@y.com" }]
p users.filter_map { it[:email] }

sentences = ["the quick fox", "jumps over", "the dog"]
p sentences.flat_map(&:split)
p sentences.map(&:split) # without flat: a list of lists

p [[1, 2], [3, [4, 5]]].flatten     # flatten goes all the way down
p [[1, 2], [3, [4, 5]]].flatten(1)  # or just one level

# TRY IT: give each user's name in capitals, but only for users with an email.
