# 087: Matching hashes
#
# `{name: String}` matches a hash with a :name key whose value is a String.
# Extra keys are allowed. Writing just `name:` captures the value into a
# variable called name. This makes pattern matching good for JSON-like data.
#
# Run: ./run 87

def greet(person)
  case person
  in { name: String => name, role: :admin } then "Welcome back, boss #{name}"
  in { name:, age: Integer => age } if age < 18 then "Hi #{name}, kid"
  in { name: } then "Hello, #{name}"
  in {} then "Hello, stranger" # matches any hash, even an empty one
  end
end

puts greet({ name: "Ada", role: :admin })
puts greet({ name: "Tim", age: 9 })
puts greet({ name: "Grace", age: 40, city: "NYC" })
puts greet({})

# Nested data, as from a web API.
response = { status: 200, body: { user: { id: 7, tags: ["new"] } } }
case response
in { status: 200, body: { user: { id:, tags: [*, "new", *] } } }
  puts "new user #{id}"
end

# `**nil` means "no other keys", and `**rest` collects the other keys.
case { x: 1, y: 2 }
in { x: 1, **rest }
  p rest # {y: 2}
end

# TRY IT: add `**nil` after `name:` in the third pattern. Who is a stranger now?
