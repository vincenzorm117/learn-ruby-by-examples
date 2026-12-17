# 095: Handling values that may be nil
#
# Many methods give nil when they find nothing. `&.` calls a method only if
# the value is not nil, and otherwise gives nil, so a chain of calls stops
# safely. `||` then supplies a default. These cover most "maybe missing"
# values without an if.
#
# Run: ./run 95

users = { "ada" => { email: "ada@example.com" }, "tim" => {} }

def email_domain(users, name)
  users[name]&.fetch(:email, nil)&.split("@")&.last
end

p email_domain(users, "ada") # "example.com"
p email_domain(users, "tim") # nil: no email
p email_domain(users, "bob") # nil: no user

name = users["bob"]&.fetch(:name, nil) || "unknown"
p name

# Pattern matching handles nil explicitly.
def describe(value)
  case value
  in nil then "missing"
  in String => s then "text: #{s}"
  end
end

puts describe(nil), describe("x")

# users["bob"][:email] # ERROR NoMethodError: undefined method '[]' for nil

# TRY IT: what does nil.to_a, nil.to_s and nil.to_i give?
