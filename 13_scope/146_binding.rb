# 146: binding: a scope as an object
#
# `binding` captures the current scope: its local variables and self. You can
# read and set the variables in it later, even after the method has
# returned. Templates (ERB) and debuggers use this. You will rarely need it,
# but it shows what a scope really is.
#
# Run: ./run 146

# (ruby -w warns that these variables look unused: it cannot tell that
# binding will reach them.)
def make_scope
  secret = 42
  name = "inside"
  binding
end

scope = make_scope
p scope.local_variables              # [:secret, :name]
p scope.local_variable_get(:secret)  # 42
scope.local_variable_set(:secret, 7)
p scope.local_variable_get(:secret)  # 7
p scope.receiver                     # main: the self of that scope

# ERB, from the standard library, fills a template from a binding.
require "erb"
price = 9.5
item = "tea"
template = ERB.new("<%= item %> costs <%= format('%.2f', price) %>")
puts template.result(binding)

# TRY IT: add a third variable to make_scope and read it from outside.
