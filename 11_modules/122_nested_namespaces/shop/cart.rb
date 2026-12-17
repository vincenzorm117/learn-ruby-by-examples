# Part of lesson 122.

module Shop
  class Cart
    def initialize
      @items = []
    end

    def add(item) = @items << item # Item would be found here as Shop::Item

    def summary
      total = @items.sum(&:price)
      "#{@items.size} items, #{format("%.2f", total)} (shop version #{VERSION})"
    end
  end
end
