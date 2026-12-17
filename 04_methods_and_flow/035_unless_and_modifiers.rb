# 035: unless, and conditions at the end of a line
#
# `unless` is "if not". A short `if` or `unless` can also go at the end of a
# statement, which reads like English: `puts "hi" if friendly`. Use this form
# for one-line actions and guard clauses.
#
# Run: ./run 35

logged_in = false

unless logged_in
  puts "please log in"
end

puts "you have mail" if logged_in
puts "nothing to show" unless logged_in

def withdraw(balance, amount)
  return "refused" if amount > balance # a guard clause

  "new balance #{balance - amount}"
end

puts withdraw(100, 30)
puts withdraw(100, 300)

# unless with else is allowed, but hard to read. Prefer if with else.

# TRY IT: rewrite the unless block as a single line with a modifier.
