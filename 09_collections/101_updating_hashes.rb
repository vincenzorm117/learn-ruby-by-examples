# 101: Changing hashes
#
# `delete` removes a key and gives its value. `merge` combines two hashes, with
# the second winning, or a block deciding. `update` is merge that changes the
# hash itself. `slice` and `except` keep or drop some keys.
#
# Run: ./run 101

settings = { theme: "dark", font: "mono", size: 12 }

p settings.delete(:font) # "mono"
p settings

defaults = { theme: "light", size: 10, lang: "en" }
p defaults.merge(settings) # settings win where both have a key

stock = { apples: 3, pears: 1 }
delivery = { apples: 10, plums: 4 }
p stock.merge(delivery) { |_key, old, new| old + new } # add on conflicts

stock.update(plums: 2)
p stock

p settings.slice(:theme)        # {theme: "dark"}
p settings.except(:theme)       # {size: 12}
p settings.filter_map { |key, value| key if value.is_a?(Integer) }
p settings.invert               # values become keys

# TRY IT: merge three hashes in one call: a.merge(b, c).
