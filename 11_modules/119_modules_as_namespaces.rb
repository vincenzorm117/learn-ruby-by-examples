# 119: Modules as namespaces
#
# A module groups related classes, methods and constants under one name, so
# they do not clash with others. Reach inside a module with `::`. Two modules
# can each have a class called Item, and both work.
#
# Run: ./run 119

module Shop
  TAX_RATE = 0.2

  class Item
    attr_reader :name, :price

    def initialize(name, price)
      @name = name
      @price = price
    end

    def price_with_tax = price * (1 + TAX_RATE) # TAX_RATE is found inside Shop
  end
end

module Library
  class Item
    def initialize(title)
      @title = title
    end

    def to_s = "a book: #{@title}"
  end
end

tea = Shop::Item.new("tea", 2.5)
puts tea.price_with_tax
puts Library::Item.new("Dune")
p Shop::TAX_RATE

# Item.new("x") # ERROR NameError: uninitialized constant Item

# TRY IT: add a constant Shop::CURRENCY and use it in Item.
