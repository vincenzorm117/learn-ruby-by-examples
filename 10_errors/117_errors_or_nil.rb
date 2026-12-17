# 117: Should it raise, or give nil?
#
# Ruby's own methods show the usual rule. When "not found" is a normal
# answer, give nil: `hash[key]`, `list.find`. When it is a mistake, raise:
# `hash.fetch(key)`. Many methods come in both forms, and you choose by what
# a missing value means to your code.
#
# Run: ./run 117

stock = { apples: 3 }

p stock[:pears]                # nil: fine, maybe we sell no pears
p stock.fetch(:pears, 0)       # a default instead
begin
  stock.fetch(:pears)          # a mistake if pears must be listed
rescue KeyError => e
  puts "KeyError: #{e.message}"
end

p [1, 2, 3].find(&:even?)      # 2, or nil if none
p Integer("12", exception: false) # 12, or nil if not a number
p "abc".match(/\d/)             # nil
p "abc"[/\d/]                   # nil

# A method you write can offer both, in the same style.
def find_user(users, id) = users.find { |user| user[:id] == id }
def find_user!(users, id) = find_user(users, id) || raise(KeyError, "no user #{id}")

users = [{ id: 1, name: "Ada" }]
p find_user(users, 2)
p find_user!(users, 1)

# TRY IT: call find_user!(users, 2) outside a begin block, and read the error.
