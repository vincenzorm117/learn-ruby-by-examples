# 122: Nested namespaces in a folder of files
#
# Bigger programs mirror their namespaces in folders: Shop::Cart lives in
# shop/cart.rb. Here shop.rb requires the files of its parts, so one require
# loads the whole Shop. Inside a module, names are found in the module first,
# then in the ones around it.
#
# Run: ./run 122

require_relative "shop"

cart = Shop::Cart.new
cart.add(Shop::Item.new("tea", 2.5))
cart.add(Shop::Item.new("cake", 4.0))
puts cart.summary
p Shop::Cart.name # "Shop::Cart": the full name, namespace included

# :: at the very start means "from the top level", skipping any namespaces.
p ::Shop::VERSION

# TRY IT: add shop/discount.rb with a Shop::Discount class, and require it in
# shop.rb.
